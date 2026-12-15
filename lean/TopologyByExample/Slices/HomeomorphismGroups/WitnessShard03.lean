/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared00
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CofiniteRefinement
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.HedgehogCone
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.BaireMetricC
import TopologyByExample.Spaces.BernsteinConnectedSet
import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
import TopologyByExample.Spaces.ClosureComplementOriginal
import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.GapGrid
import TopologyByExample.Spaces.IncidenceActions
import TopologyByExample.Spaces.IncidenceBases
public import TopologyByExample.Spaces.IncidenceExamples
import TopologyByExample.Spaces.IncidenceTopology
import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
import TopologyByExample.Spaces.PeriodicComponents
public import TopologyByExample.Spaces.PeriodicSpectrum
public import TopologyByExample.Spaces.PuncturedInterval
import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
import TopologyByExample.Spaces.RigidContinuumCube
import TopologyByExample.Spaces.SplitIntervalPseudoArc
import TopologyByExample.Spaces.Telophase
import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
import TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FamilyMainClosures
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Lawrence.PressingDown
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
import TopologyByExample.Theorems.OrderCountablyMetacompact
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.RightOrderTopologies
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallCardinalityLargeWeight
import TopologyByExample.Theorems.SmallClasses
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
import TopologyByExample.Theorems.UpperMetacompactness
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 03 for explicit study spaces.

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
private noncomputable abbrev spN3X2ESB7L6PT := ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)
private noncomputable abbrev spJOBVIKBRURLX := (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)
private noncomputable abbrev spGXDCMVFTVCNV := TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)
private noncomputable abbrev spY3275DW3ZW7S := (Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)
private noncomputable abbrev spKYA72MMXN4YK := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
private noncomputable abbrev sp6OPD5YP3LL73 := (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)
private noncomputable abbrev spCPHRIJRGVSCT := (ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)
private noncomputable abbrev spD2ZWSUEA372J := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
private noncomputable abbrev spYVUAVUG6IUMD := (TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)
private noncomputable abbrev spQBY3I3ZQDUXG := (ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)
private theorem factTKGRE3WPD4JF : TopologyByExample.StronglyTwoHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_stronglyTwoHomogeneous
private theorem factKPALXDYWNNS6 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℚ) :=
  propLogic35ABAMOZBBM3 _ _ _ Shared00.factPTULVT4EMLJ2 Shared00.factNDGUE3DKGF5B (fun _ _ ↦ «conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := (ℚ)))
private theorem factELCI73MRWDRH : ¬(TopologyByExample.CountableDenseHomogeneousSpace ℚ) :=
  propLogicIILMPSK7RW6E _ _ _ Shared00.factPTULVT4EMLJ2 Shared00.fact2YZ2OCMPAORA (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (ℚ)) (h2 := h2))
private theorem factDJOAVSDTWKG5 : ¬(IndiscreteTopology ℚ) :=
  propLogicBTI3WTX5LYSO _ _ Shared00.factTHHTKWQCMWS4 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℚ)))
private theorem fact4AM3TS6G3P6I : ¬(PreconnectedSpace ℚ) :=
  propLogicT6Q6UI2ZKA6R _ _ _ Shared00.factW3XJIAIIZI3E factDJOAVSDTWKG5 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℚ)))
private theorem factQXGHOHG7QR2S : ¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ)) :=
  propLogic2A4QOZ2YRGUV _ _ Shared00.fact35ERTFUR3A7U («conditional_rule.sum-not-rigid-clauses» (X := (ℝ)) (Y := (ℝ)))
private theorem factM2W3Y32LTCTK : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic2A4QOZ2YRGUV _ _ Shared00.factDFQWE6BEEUNS («conditional_rule.sum-finite-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem factQHRQL3MDE45S : ¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic2A4QOZ2YRGUV _ _ Shared00.factNBOD5V3M76RA («conditional_rule.sum-countable-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact7XOOK54LYN22 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic2A4QOZ2YRGUV _ _ Shared00.factJ2ITZT25VVIK («conditional_rule.sum-abelian-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem factLW3Z7ILFMCZZ : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ ℝ)) :=
  propLogic2A4QOZ2YRGUV _ _ Shared00.factQWG33HFA5PGD («conditional_rule.sum-torsion-homeo-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem fact53Q4OFB2GBCI : TopologyByExample.LocalModels.Charts ℝ (Set.Ici (0 : ℝ)) :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factSZK62QEXEFSH (fun h1 ↦ «conditional_rule.locally-one-euclidean-implies-locally-half-line» (X := (ℝ)) (h1 := h1))
private theorem factR2WCL74NM3XT : LocallyCompactSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ fact53Q4OFB2GBCI (fun h1 ↦ «conditional_rule.locally-half-line-implies-locally-compact» (X := (ℝ)) (h1 := h1))
private theorem fact3EEKCIEUHQH6 : LocallyCompactSpace (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ factR2WCL74NM3XT factR2WCL74NM3XT («conditional_rule.sum-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem factHIY47BYKDU7T : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
private theorem fact7DCE5OJAYXNO : LocallyConnectedSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factHIY47BYKDU7T (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
private theorem factOLNGXO54CL67 : LocallyConnectedSpace (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ fact7DCE5OJAYXNO fact7DCE5OJAYXNO («conditional_rule.sum-locally-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem factOHA667NIC4QV : T2Space (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factL2R2SRW6CPR6 Shared00.factL2R2SRW6CPR6 («conditional_rule.sum-t2» (X := (ℝ)) (Y := (ℝ)))
private theorem factE5H74LJSYTXI : TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ ℝ) :=
  propLogicQFMCZQKWRTHQ _ _ _ _ fact3EEKCIEUHQH6 factOLNGXO54CL67 factOHA667NIC4QV (fun _ _ _ ↦ «conditional_rule.locally-compact-locally-connected-t2-implies-compact-open-homeo-group» (X := (ℝ ⊕ ℝ)))
private theorem factSMHWKAWIE5FM : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_admitsTopologicalGroupStructure
private theorem factHJI7UOLWHZW5 : TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic2ONNXVYZFURY _ _ factSMHWKAWIE5FM (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ ⊕ ℝ)))
private theorem factW6TS4AXLKZ7I : TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogic2ONNXVYZFURY _ _ factHJI7UOLWHZW5 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ ⊕ ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h39 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h39
private theorem factLVEMYTBIQ26Y : ¬(PreconnectedSpace (ℝ ⊕ ℝ)) :=
  have _h40 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h41 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℝ)) (Y := (ℝ)))
private theorem factA5FABNR5EQOZ : ¬(TotallySeparatedSpace (ℝ ⊕ ℝ)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.fact5NAPMU2TGSHO («conditional_rule.sum-totally-separated» (X := (ℝ)) (Y := (ℝ)))
private theorem fact7NXASRN32UOC : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ ℝ)) :=
  propLogicYFONIEFLNX4A _ _ _ factLVEMYTBIQ26Y factA5FABNR5EQOZ (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (ℝ ⊕ ℝ)) (h2 := h2))
private theorem factX2OEBAQOSGBN : ¬(DiscreteTopology (ℝ ⊕ ℝ)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.factYQUULD2MIZOO («conditional_rule.sum-discrete» (X := (ℝ)) (Y := (ℝ)))
private theorem factEKW3FEHLYZJ7 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ ℝ)) :=
  propLogicLWJE4IVQAAPA _ _ _ factLVEMYTBIQ26Y factX2OEBAQOSGBN (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℝ ⊕ ℝ)) (h2 := h2))
private theorem factFBFH5D4XVFSC : TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ ℝ) :=
  propLogic42THJ6MRAORO _ _ Shared00.factYLQKHMK7F6J3 Shared00.factYLQKHMK7F6J3 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℝ)) (Y := (ℝ)))
private theorem factUI7SUBMDE7HY : TopologyByExample.OpenOrbitsSpace (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.fact7XPW3ZPNTAOP Shared00.fact7XPW3ZPNTAOP («conditional_rule.sum-open-orbits» (X := (ℝ)) (Y := (ℝ)))
private theorem factPSYBIFCRYUXC : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
private theorem factYKIZMQEO6HX5 : ¬(Subsingleton ℝ) :=
  have _h57 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicBTI3WTX5LYSO _ _ factPSYBIFCRYUXC (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
private theorem fact4ZITIS3LSJUD : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ) :=
  propLogicZZGHTQPGM6GV _ _ _ Shared00.factUYZNWAUJWACQ factYKIZMQEO6HX5 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℝ)))
private theorem factDB4PEXOC6PWZ : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ ℝ)) :=
  propLogicF5BNU2YWZFZ4 _ _ fact4ZITIS3LSJUD fact4ZITIS3LSJUD («conditional_rule.sum-hfpp-reflects» (X := (ℝ)) (Y := (ℝ)))
private theorem factFJRLYN46S2Q6 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factIFUZKMYVQ2NW Shared00.factIFUZKMYVQ2NW («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℝ)) (Y := (ℝ)))
private theorem factVIFHJ2UV4YAL : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) := TopologyByExample.PolishSpaces.puncturedOpenInterval_countableDenseHomogeneous
private theorem factJZIJUXSEBSHH : T1Space (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factX7E4JT5B7UY7 Shared00.factX7E4JT5B7UY7 («conditional_rule.sum-t1» (X := (ℝ)) (Y := (ℝ)))
private theorem factTYFTCGADRKQ6 : ¬(CompactSpace (ℝ ⊕ ℝ)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.factORBRTPO755C3 («conditional_rule.sum-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem factSVHX3BL2TR4R : TopologicalSpace.MetrizableSpace (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factJBDAY6ADIMF2 Shared00.factJBDAY6ADIMF2 («conditional_rule.sum-metrizable» (X := (ℝ)) (Y := (ℝ)))
private theorem factBVKACHXEZZMV : ¬(Finite (ℝ ⊕ ℝ)) :=
  propLogicZ3UQKDYSAYKN _ _ Shared00.factEHXG6KG7HX76 («conditional_rule.sum-finite» (X := (ℝ)) (Y := (ℝ)))
private theorem factPTHRPOKP6UQT : T0Space (ℝ ⊕ ℝ) :=
  propLogicY4TS5ZRCONYK _ _ Shared00.factN6XS3NTYFNIT Shared00.factN6XS3NTYFNIT («conditional_rule.sum-t0» (X := (ℝ)) (Y := (ℝ)))
private theorem fact3MNPQNFI7NOB : TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ) := TopologyByExample.HomeoGroups.rightOrderRevNat_rigid
private theorem factA26X6GIV6GID : TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact3MNPQNFI7NOB (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem factBJ72BSQBR3FC : TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogicOVQ5B3QYRHE2 _ _ factA26X6GIV6GID (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem factLVSQ4YLNT6AI : TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact3MNPQNFI7NOB (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem factHRQPQ73YYJJS : TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2ONNXVYZFURY _ _ factA26X6GIV6GID (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem factSKQ7VIQMWF3E : TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ) :=
  have h83 : WellFoundedGT ℕᵒᵈ := inferInstance
  let : WellFoundedGT ℕᵒᵈ := h83
  (by
    let X := ℕᵒᵈ
    let h_reverse_well_ordered := h83
    exact (TopologyByExample.RightOrderTopologies.scatteredSpace))
private theorem factTT3HL3AXYZEF : TopologyByExample.AnticompactSpace (Topology.WithUpper ℕᵒᵈ) := TopologyByExample.FamilyMainClosures.rightOrderReverseNaturals_anticompactSpace
private theorem factUAWXSWXNOORU : TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕᵒᵈ) :=
  propLogicILAKSUV5ZV37 _ _ _ factSKQ7VIQMWF3E factTT3HL3AXYZEF (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem factGFNW72QL6ICK : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h87 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h87
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h87
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
private theorem factPC2ZT4J2ASO2 : ¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicPO62FX7M2V75 _ _ _ fact3MNPQNFI7NOB factGFNW72QL6ICK (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem factNPFRKIT7BXAY : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
private theorem factEOFFNJWO4Z26 : ¬(T1Space (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicLZFW2EXM5DJO _ _ _ _ factSKQ7VIQMWF3E fact3MNPQNFI7NOB factGFNW72QL6ICK (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact7Q5UUJGNNOMQ : ¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicNXLAYIACK4BU _ _ _ factNPFRKIT7BXAY factEOFFNJWO4Z26 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact6EVM7ONQOA26 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factNPFRKIT7BXAY factGFNW72QL6ICK (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem factIFRAQAKSA6JN : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicMOXRQAPASZVF _ _ _ factEOFFNJWO4Z26 fact6EVM7ONQOA26 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-t1-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
private theorem factCA67OQKW4RRN : ¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicBTI3WTX5LYSO _ _ factPC2ZT4J2ASO2 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem factWT2OZMKJBZKM : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h104 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h104
  have h105 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h104
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h105
  have h106 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h106
  have h107 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h107
  have h108 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h104
    let h_nonempty := h105
    let h_no_bot := h106
    let h_countable := h107
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h104
    let h_nonempty := h105
    let h_no_bot := h106
    let h_countable := h107
    let h_countable_coinitial := h108
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
private theorem factMISWSTGFK7EC : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicHSOW4744KAQM _ _ factWT2OZMKJBZKM (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact6LAXIQWWGOJY : ¬(Finite (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicBTI3WTX5LYSO _ _ factMISWSTGFK7EC (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem factDSR7AT5TGLVD : ¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicHXGCY2TARWSJ _ _ _ factA26X6GIV6GID fact6LAXIQWWGOJY (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem factCP7YTX35HX3O : ¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicPO62FX7M2V75 _ _ _ fact3MNPQNFI7NOB factGFNW72QL6ICK (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem factK6NUSRYCPAFY : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ) :=
  propLogicZAO4KPUPURWI _ _ _ fact3MNPQNFI7NOB factGFNW72QL6ICK (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
private theorem factFEYB4DCDRVYW : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicBTI3WTX5LYSO _ _ factCP7YTX35HX3O (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem factKDWCAAMNTWDO : Countable (Topology.WithUpper ℕᵒᵈ) :=
  have h121 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h121
  (by
    let X := ℕᵒᵈ
    let h_countable := h121
    exact (TopologyByExample.RightOrderTopologies.countable))
private theorem factHGFD2HBHPBUD : FirstCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  have h123 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h123
  have h124 : ∀ x : ℕᵒᵈ, ∃ s ⊆ Set.Iio x, s.Countable ∧ ∀ y < x, ∃ z ∈ s, y ≤ z := (by
    let X := ℕᵒᵈ
    let h_countable := h123
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_countable := h123
    let h_countable_cofinal_below := h124
    exact (TopologyByExample.RightOrderTopologies.firstCountableTopology h_countable_cofinal_below))
private theorem factXSFLQETPD7LI : SecondCountableTopology (Topology.WithUpper ℕᵒᵈ) :=
  propLogicVXPYTCAQVOBL _ _ _ factKDWCAAMNTWDO factHGFD2HBHPBUD (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem factM57TDSZCIEDT : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicNDFIW4KYMVYV _ _ _ factXSFLQETPD7LI factCP7YTX35HX3O (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem factBC2KT5VBHZA3 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicPO62FX7M2V75 _ _ _ factK6NUSRYCPAFY factGFNW72QL6ICK (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem factLUSDERJUFNVA : ¬(T2Space (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicBTI3WTX5LYSO _ _ factEOFFNJWO4Z26 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem factMJX55JWXDJBQ : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
private theorem factJI4FHSPOPNPL : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2ONNXVYZFURY _ _ factMJX55JWXDJBQ (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem factEUA3Y4AV7RI2 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogicOVQ5B3QYRHE2 _ _ factJI4FHSPOPNPL (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem fact4KIHYOWLI5N2 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogicOVQ5B3QYRHE2 _ _ factEUA3Y4AV7RI2 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem factDYUMD6O5ZNXR : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicHSOW4744KAQM _ _ factLUSDERJUFNVA (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpper ℕᵒᵈ)))
private theorem factCJRAS5NL4KMI : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h143 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h143
  have h144 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h143
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h144
  have h145 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h145
  have h146 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h146
  have h147 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h143
    let h_nonempty := h144
    let h_no_bot := h145
    let h_countable := h146
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h143
    let h_nonempty := h144
    let h_no_bot := h145
    let h_countable := h146
    let h_countable_coinitial := h147
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUJGZLKAZGNIU : ¬(∃ o : LinearOrder (Topology.WithUpper ℕᵒᵈ), @OrderTopology (Topology.WithUpper ℕᵒᵈ) _ o.toPreorder) := by
  have h148 : (∃ o : LinearOrder (Topology.WithUpper ℕᵒᵈ), @OrderTopology (Topology.WithUpper ℕᵒᵈ) _ o.toPreorder) → (TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) := by
    clear * -
    let X : Type _ := Topology.WithUpper ℕᵒᵈ
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-countably-metacompact» (X := X) (h1 := h1) : TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ))
    | exact («conditional_rule.linearly-orderable-implies-countably-metacompact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ))
  have h141 : ¬(∃ o : LinearOrder (Topology.WithUpper ℕᵒᵈ), @OrderTopology (Topology.WithUpper ℕᵒᵈ) _ o.toPreorder) := propLogicBTI3WTX5LYSO (TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) (∃ o : LinearOrder (Topology.WithUpper ℕᵒᵈ), @OrderTopology (Topology.WithUpper ℕᵒᵈ) _ o.toPreorder) factCJRAS5NL4KMI h148
  exact h141
private theorem factMUJN2T3JJINK : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicHSOW4744KAQM _ _ factUJGZLKAZGNIU (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Topology.WithUpper ℕᵒᵈ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFGDM3NMTXD6P : ¬(TopologyByExample.BihomogeneousSpace (spD2ZWSUEA372J)) := by
  have h151 : (TopologyByExample.BihomogeneousSpace (spD2ZWSUEA372J)) → (TopologyByExample.AbelianHomeomorphismGroup (spD2ZWSUEA372J)) → (TopologyByExample.TorsionHomeomorphismGroup (spD2ZWSUEA372J)) := by
    clear * -
    let X : Type _ := spD2ZWSUEA372J
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (spD2ZWSUEA372J) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (spD2ZWSUEA372J) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (spD2ZWSUEA372J))
  have h150 : ¬(TopologyByExample.BihomogeneousSpace (spD2ZWSUEA372J)) := propLogicYBXLQPAK6EFF (TopologyByExample.AbelianHomeomorphismGroup (spD2ZWSUEA372J)) (TopologyByExample.BihomogeneousSpace (spD2ZWSUEA372J)) (TopologyByExample.TorsionHomeomorphismGroup (spD2ZWSUEA372J)) Shared00.fact6ESMES743OH4 Shared00.factRKMAGYXCFDVR h151
  exact h150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCAHWSO6UGL5C : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spD2ZWSUEA372J)) := by
  have h153 : (TopologyByExample.StronglyTwoHomogeneousSpace (spD2ZWSUEA372J)) → (TopologyByExample.BihomogeneousSpace (spD2ZWSUEA372J)) := by
    clear * -
    let X : Type _ := spD2ZWSUEA372J
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (spD2ZWSUEA372J) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (spD2ZWSUEA372J))
  have h152 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spD2ZWSUEA372J)) := propLogicBTI3WTX5LYSO (TopologyByExample.BihomogeneousSpace (spD2ZWSUEA372J)) (TopologyByExample.StronglyTwoHomogeneousSpace (spD2ZWSUEA372J)) factFGDM3NMTXD6P h153
  exact h152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZ7OOQXJOD4L7 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spD2ZWSUEA372J)) := by
  have h155 : (Countable (spD2ZWSUEA372J)) → (¬(DiscreteTopology (spD2ZWSUEA372J))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (spD2ZWSUEA372J))) := by
    clear * -
    let X : Type _ := spD2ZWSUEA372J
    intro h1 h2
    let : Countable (spD2ZWSUEA372J) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spD2ZWSUEA372J)))
  have h154 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spD2ZWSUEA372J)) := propLogicIILMPSK7RW6E (Countable (spD2ZWSUEA372J)) (TopologyByExample.CountableDenseHomogeneousSpace (spD2ZWSUEA372J)) (DiscreteTopology (spD2ZWSUEA372J)) Shared00.factNCVOABNUM7JX Shared00.factIT5QGQEEZWQH h155
  exact h154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOAB4V6HPIWRO : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spD2ZWSUEA372J)) := by
  have h157 : (T0Space (spD2ZWSUEA372J)) → (TopologyByExample.AdmitsTopologicalGroupStructure (spD2ZWSUEA372J)) → (T2Space (spD2ZWSUEA372J)) := by
    clear * -
    let X : Type _ := spD2ZWSUEA372J
    intro h1 h2
    let : T0Space (spD2ZWSUEA372J) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (spD2ZWSUEA372J) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (spD2ZWSUEA372J))
  have h156 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spD2ZWSUEA372J)) := propLogicNXLAYIACK4BU (TopologyByExample.AdmitsTopologicalGroupStructure (spD2ZWSUEA372J)) (T0Space (spD2ZWSUEA372J)) (T2Space (spD2ZWSUEA372J)) Shared00.fact2DVPFTSIWXY7 Shared00.factIZW72JJMVT4V h157
  exact h156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKAOE7IBZR3WW : TopologyByExample.StronglyConnectedSpace (spD2ZWSUEA372J) := by
  have h160 : (PreirreducibleSpace (spD2ZWSUEA372J)) → (TopologyByExample.StronglyConnectedSpace (spD2ZWSUEA372J)) := by
    clear * -
    let X : Type _ := spD2ZWSUEA372J
    intro h1
    let : PreirreducibleSpace (spD2ZWSUEA372J) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (spD2ZWSUEA372J))
  have h159 : TopologyByExample.StronglyConnectedSpace (spD2ZWSUEA372J) := propLogic2ONNXVYZFURY (PreirreducibleSpace (spD2ZWSUEA372J)) (TopologyByExample.StronglyConnectedSpace (spD2ZWSUEA372J)) Shared00.factB73OD4A2BASC h160
  exact h159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCDZPGPTSJE5H : PreconnectedSpace (spD2ZWSUEA372J) := by
  have h161 : (TopologyByExample.StronglyConnectedSpace (spD2ZWSUEA372J)) → (PreconnectedSpace (spD2ZWSUEA372J)) := by
    clear * -
    let X : Type _ := spD2ZWSUEA372J
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (spD2ZWSUEA372J) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (spD2ZWSUEA372J))
  have h158 : PreconnectedSpace (spD2ZWSUEA372J) := propLogicOVQ5B3QYRHE2 (PreconnectedSpace (spD2ZWSUEA372J)) (TopologyByExample.StronglyConnectedSpace (spD2ZWSUEA372J)) factKAOE7IBZR3WW h161
  exact h158
private theorem fact3YS6O62ATBSA : ¬(TopologyByExample.AbelianHomeomorphismGroup (spKYA72MMXN4YK)) :=
  have h164 : ∃ a b : TopologyByExample.Spaces.Incidence.periodic.G, a * b ≠ b * a := TopologyByExample.Spaces.Incidence.periodic_noncomm
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    let h_nonabelian := h164
    exact (TopologyByExample.Spaces.Incidence.Model.noncomm M h_nonabelian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2JZ5UUCMZ6QT : ¬(TopologyByExample.RigidSpace (spKYA72MMXN4YK)) := by
  have h165 : (TopologyByExample.RigidSpace (spKYA72MMXN4YK)) → (TopologyByExample.AbelianHomeomorphismGroup (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1
    let : TopologyByExample.RigidSpace (spKYA72MMXN4YK) := h1
    exact («conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (spKYA72MMXN4YK))
  have h162 : ¬(TopologyByExample.RigidSpace (spKYA72MMXN4YK)) := propLogicBTI3WTX5LYSO (TopologyByExample.AbelianHomeomorphismGroup (spKYA72MMXN4YK)) (TopologyByExample.RigidSpace (spKYA72MMXN4YK)) fact3YS6O62ATBSA h165
  exact h162
private theorem factJABW5O7GFBRT : TopologyByExample.UniquelyHomogeneousSpace (spKYA72MMXN4YK) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTE6E7PTM4ZNU : TopologyByExample.HomogeneousSpace (spKYA72MMXN4YK) := by
  have h169 : (TopologyByExample.UniquelyHomogeneousSpace (spKYA72MMXN4YK)) → (TopologyByExample.HomogeneousSpace (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace (spKYA72MMXN4YK) := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (spKYA72MMXN4YK))
  have h167 : TopologyByExample.HomogeneousSpace (spKYA72MMXN4YK) := propLogicOVQ5B3QYRHE2 (TopologyByExample.HomogeneousSpace (spKYA72MMXN4YK)) (TopologyByExample.UniquelyHomogeneousSpace (spKYA72MMXN4YK)) factJABW5O7GFBRT h169
  exact h167
private theorem factVOK4WW6H24IE : ¬(Finite (spKYA72MMXN4YK)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUFN2K6JJDM6O : ¬(TopologyByExample.FiniteHomeomorphismGroup (spKYA72MMXN4YK)) := by
  have h171 : (TopologyByExample.HomogeneousSpace (spKYA72MMXN4YK)) → (TopologyByExample.FiniteHomeomorphismGroup (spKYA72MMXN4YK)) → (Finite (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (spKYA72MMXN4YK) := h1
    let : TopologyByExample.FiniteHomeomorphismGroup (spKYA72MMXN4YK) := h2
    exact («conditional_rule.homogeneous-finite-homeo-implies-finite» (X := X) : Finite (spKYA72MMXN4YK))
  have h166 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spKYA72MMXN4YK)) := propLogic7P4VMALEVM6E (Finite (spKYA72MMXN4YK)) (TopologyByExample.FiniteHomeomorphismGroup (spKYA72MMXN4YK)) (TopologyByExample.HomogeneousSpace (spKYA72MMXN4YK)) factTE6E7PTM4ZNU factVOK4WW6H24IE h171
  exact h166
private theorem factIIB4AQ7RBGO6 : Countable (spKYA72MMXN4YK) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHK2IXTNI7RRC : TopologyByExample.CountableHomeomorphismGroup (spKYA72MMXN4YK) := by
  have h174 : (Countable (spKYA72MMXN4YK)) → (TopologyByExample.UniquelyHomogeneousSpace (spKYA72MMXN4YK)) → (TopologyByExample.CountableHomeomorphismGroup (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1 h2
    let : Countable (spKYA72MMXN4YK) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (spKYA72MMXN4YK) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (spKYA72MMXN4YK))
  have h172 : TopologyByExample.CountableHomeomorphismGroup (spKYA72MMXN4YK) := propLogicB6XQEAJICZUX (Countable (spKYA72MMXN4YK)) (TopologyByExample.CountableHomeomorphismGroup (spKYA72MMXN4YK)) (TopologyByExample.UniquelyHomogeneousSpace (spKYA72MMXN4YK)) factIIB4AQ7RBGO6 factJABW5O7GFBRT h174
  exact h172
private theorem factSK3WTCQKJSGV : TopologyByExample.TorsionHomeomorphismGroup (spKYA72MMXN4YK) :=
  have h176 : ∀ g : TopologyByExample.Spaces.Incidence.periodic.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := TopologyByExample.Spaces.Incidence.periodic_order
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    let h_torsion := h176
    exact (TopologyByExample.Spaces.Incidence.torsion M.sharp h_torsion))
private theorem factZKN5BOKDKZSV : TopologyByExample.CompactOpenHomeoGroup (spKYA72MMXN4YK) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6XFN4QAPUTLT : ¬(TopologyByExample.BihomogeneousSpace (spKYA72MMXN4YK)) := by
  have h179 : (TopologyByExample.UniquelyHomogeneousSpace (spKYA72MMXN4YK)) → (TopologyByExample.BihomogeneousSpace (spKYA72MMXN4YK)) → (TopologyByExample.AbelianHomeomorphismGroup (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spKYA72MMXN4YK) := h1
    let : TopologyByExample.BihomogeneousSpace (spKYA72MMXN4YK) := h2
    exact («conditional_rule.uniquely-homogeneous-bihomogeneous-implies-abelian-homeo» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (spKYA72MMXN4YK))
  have h178 : ¬(TopologyByExample.BihomogeneousSpace (spKYA72MMXN4YK)) := propLogic7P4VMALEVM6E (TopologyByExample.AbelianHomeomorphismGroup (spKYA72MMXN4YK)) (TopologyByExample.BihomogeneousSpace (spKYA72MMXN4YK)) (TopologyByExample.UniquelyHomogeneousSpace (spKYA72MMXN4YK)) factJABW5O7GFBRT fact3YS6O62ATBSA h179
  exact h178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYKXFSU4RGYY7 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spKYA72MMXN4YK)) := by
  have h181 : (TopologyByExample.StronglyTwoHomogeneousSpace (spKYA72MMXN4YK)) → (TopologyByExample.UniquelyHomogeneousSpace (spKYA72MMXN4YK)) → (Finite (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (spKYA72MMXN4YK) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (spKYA72MMXN4YK) := h2
    exact («conditional_rule.strongly-2-homogeneous-uniquely-homogeneous-implies-finite» (X := X) : Finite (spKYA72MMXN4YK))
  have h180 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spKYA72MMXN4YK)) := propLogic4UB2S7LKD7V7 (Finite (spKYA72MMXN4YK)) (TopologyByExample.StronglyTwoHomogeneousSpace (spKYA72MMXN4YK)) (TopologyByExample.UniquelyHomogeneousSpace (spKYA72MMXN4YK)) factJABW5O7GFBRT factVOK4WW6H24IE h181
  exact h180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMWLIKE2FTVFJ : TopologyByExample.FinitelyManyOrbitsSpace (spKYA72MMXN4YK) := by
  have h183 : (TopologyByExample.HomogeneousSpace (spKYA72MMXN4YK)) → (TopologyByExample.FinitelyManyOrbitsSpace (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1
    let : TopologyByExample.HomogeneousSpace (spKYA72MMXN4YK) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (spKYA72MMXN4YK))
  have h182 : TopologyByExample.FinitelyManyOrbitsSpace (spKYA72MMXN4YK) := propLogicOVQ5B3QYRHE2 (TopologyByExample.FinitelyManyOrbitsSpace (spKYA72MMXN4YK)) (TopologyByExample.HomogeneousSpace (spKYA72MMXN4YK)) factTE6E7PTM4ZNU h183
  exact h182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6QJ4D6LP3WFU : TopologyByExample.OpenOrbitsSpace (spKYA72MMXN4YK) := by
  have h185 : (TopologyByExample.HomogeneousSpace (spKYA72MMXN4YK)) → (TopologyByExample.OpenOrbitsSpace (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1
    let : TopologyByExample.HomogeneousSpace (spKYA72MMXN4YK) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (spKYA72MMXN4YK))
  have h184 : TopologyByExample.OpenOrbitsSpace (spKYA72MMXN4YK) := propLogic2ONNXVYZFURY (TopologyByExample.HomogeneousSpace (spKYA72MMXN4YK)) (TopologyByExample.OpenOrbitsSpace (spKYA72MMXN4YK)) factTE6E7PTM4ZNU h185
  exact h184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSMILUN5Y6DTD : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spKYA72MMXN4YK)) := by
  have h187 : (TopologyByExample.UniquelyHomogeneousSpace (spKYA72MMXN4YK)) → (TopologyByExample.HomeomorphismFixedPointProperty (spKYA72MMXN4YK)) → (Finite (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spKYA72MMXN4YK) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (spKYA72MMXN4YK) := h2
    exact («conditional_rule.uniquely-homogeneous-homeomorphism-fpp-implies-finite» (X := X) : Finite (spKYA72MMXN4YK))
  have h186 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spKYA72MMXN4YK)) := propLogic7P4VMALEVM6E (Finite (spKYA72MMXN4YK)) (TopologyByExample.HomeomorphismFixedPointProperty (spKYA72MMXN4YK)) (TopologyByExample.UniquelyHomogeneousSpace (spKYA72MMXN4YK)) factJABW5O7GFBRT factVOK4WW6H24IE h187
  exact h186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factP57UQHXQM3LR : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spKYA72MMXN4YK)) := by
  have h189 : (TopologyByExample.StronglyLocallyHomogeneousSpace (spKYA72MMXN4YK)) → (TopologyByExample.UniquelyHomogeneousSpace (spKYA72MMXN4YK)) → (Finite (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1 h2
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (spKYA72MMXN4YK) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (spKYA72MMXN4YK) := h2
    exact («conditional_rule.strongly-locally-homogeneous-uniquely-homogeneous-implies-finite» (X := X) : Finite (spKYA72MMXN4YK))
  have h188 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spKYA72MMXN4YK)) := propLogic4UB2S7LKD7V7 (Finite (spKYA72MMXN4YK)) (TopologyByExample.StronglyLocallyHomogeneousSpace (spKYA72MMXN4YK)) (TopologyByExample.UniquelyHomogeneousSpace (spKYA72MMXN4YK)) factJABW5O7GFBRT factVOK4WW6H24IE h189
  exact h188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factRHSTYAX2KI6Y : ¬(DiscreteTopology (spKYA72MMXN4YK)) := by
  have h192 : (DiscreteTopology (spKYA72MMXN4YK)) → (TopologyByExample.TorsionHomeomorphismGroup (spKYA72MMXN4YK)) → (Finite (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1 h2
    let : DiscreteTopology (spKYA72MMXN4YK) := h1
    let : TopologyByExample.TorsionHomeomorphismGroup (spKYA72MMXN4YK) := h2
    exact («conditional_rule.discrete-torsion-homeo-implies-finite» (X := X) : Finite (spKYA72MMXN4YK))
  have h191 : ¬(DiscreteTopology (spKYA72MMXN4YK)) := propLogicT6Q6UI2ZKA6R (DiscreteTopology (spKYA72MMXN4YK)) (Finite (spKYA72MMXN4YK)) (TopologyByExample.TorsionHomeomorphismGroup (spKYA72MMXN4YK)) factSK3WTCQKJSGV factVOK4WW6H24IE h192
  exact h191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTNRHYNNXBJ2M : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spKYA72MMXN4YK)) := by
  have h193 : (Countable (spKYA72MMXN4YK)) → (¬(DiscreteTopology (spKYA72MMXN4YK))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (spKYA72MMXN4YK))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1 h2
    let : Countable (spKYA72MMXN4YK) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spKYA72MMXN4YK)))
  have h190 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spKYA72MMXN4YK)) := propLogicIILMPSK7RW6E (Countable (spKYA72MMXN4YK)) (TopologyByExample.CountableDenseHomogeneousSpace (spKYA72MMXN4YK)) (DiscreteTopology (spKYA72MMXN4YK)) factIIB4AQ7RBGO6 factRHSTYAX2KI6Y h193
  exact h190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factEDYKKXEC6LCO : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spKYA72MMXN4YK)) := by
  have h195 : (TopologyByExample.AdmitsTopologicalGroupStructure (spKYA72MMXN4YK)) → (TopologyByExample.BihomogeneousSpace (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (spKYA72MMXN4YK) := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (spKYA72MMXN4YK))
  have h194 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spKYA72MMXN4YK)) := propLogicHSOW4744KAQM (TopologyByExample.AdmitsTopologicalGroupStructure (spKYA72MMXN4YK)) (TopologyByExample.BihomogeneousSpace (spKYA72MMXN4YK)) fact6XFN4QAPUTLT h195
  exact h194
private theorem factJEE7MVX2YQSP : T1Space (spKYA72MMXN4YK) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (inferInstance))
private theorem factDQHAAO4KT5NT : TopologicalSpace.NoetherianSpace (spKYA72MMXN4YK) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.noetherian))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXPIUFR7AVYNU : ¬(TopologyByExample.KCSpace (spKYA72MMXN4YK)) := by
  have h200 : (TopologicalSpace.NoetherianSpace (spKYA72MMXN4YK)) → (TopologyByExample.KCSpace (spKYA72MMXN4YK)) → (Finite (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (spKYA72MMXN4YK) := h1
    let : TopologyByExample.KCSpace (spKYA72MMXN4YK) := h2
    exact («conditional_rule.noetherian-kc-implies-finite» (X := X) : Finite (spKYA72MMXN4YK))
  have h198 : ¬(TopologyByExample.KCSpace (spKYA72MMXN4YK)) := propLogic7P4VMALEVM6E (Finite (spKYA72MMXN4YK)) (TopologyByExample.KCSpace (spKYA72MMXN4YK)) (TopologicalSpace.NoetherianSpace (spKYA72MMXN4YK)) factDQHAAO4KT5NT factVOK4WW6H24IE h200
  exact h198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIKW46DE2LRAC : ¬(T2Space (spKYA72MMXN4YK)) := by
  have h201 : (T2Space (spKYA72MMXN4YK)) → (TopologyByExample.KCSpace (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1
    let : T2Space (spKYA72MMXN4YK) := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace (spKYA72MMXN4YK))
  have h197 : ¬(T2Space (spKYA72MMXN4YK)) := propLogicBTI3WTX5LYSO (TopologyByExample.KCSpace (spKYA72MMXN4YK)) (T2Space (spKYA72MMXN4YK)) factXPIUFR7AVYNU h201
  exact h197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6XUGRG5R2R6J : CompactSpace (spKYA72MMXN4YK) := by
  have h203 : (TopologicalSpace.NoetherianSpace (spKYA72MMXN4YK)) → (CompactSpace (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1
    let : TopologicalSpace.NoetherianSpace (spKYA72MMXN4YK) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (spKYA72MMXN4YK))
  have h202 : CompactSpace (spKYA72MMXN4YK) := propLogicOVQ5B3QYRHE2 (CompactSpace (spKYA72MMXN4YK)) (TopologicalSpace.NoetherianSpace (spKYA72MMXN4YK)) factDQHAAO4KT5NT h203
  exact h202
private theorem factB7FJ26B5GT35 : PreirreducibleSpace (spKYA72MMXN4YK) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZ737IZ3TBXP2 : TopologyByExample.StronglyConnectedSpace (spKYA72MMXN4YK) := by
  have h207 : (PreirreducibleSpace (spKYA72MMXN4YK)) → (TopologyByExample.StronglyConnectedSpace (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1
    let : PreirreducibleSpace (spKYA72MMXN4YK) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (spKYA72MMXN4YK))
  have h205 : TopologyByExample.StronglyConnectedSpace (spKYA72MMXN4YK) := propLogic2ONNXVYZFURY (PreirreducibleSpace (spKYA72MMXN4YK)) (TopologyByExample.StronglyConnectedSpace (spKYA72MMXN4YK)) factB7FJ26B5GT35 h207
  exact h205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGXXVPBJFPMQL : PreconnectedSpace (spKYA72MMXN4YK) := by
  have h208 : (TopologyByExample.StronglyConnectedSpace (spKYA72MMXN4YK)) → (PreconnectedSpace (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (spKYA72MMXN4YK) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (spKYA72MMXN4YK))
  have h204 : PreconnectedSpace (spKYA72MMXN4YK) := propLogicOVQ5B3QYRHE2 (PreconnectedSpace (spKYA72MMXN4YK)) (TopologyByExample.StronglyConnectedSpace (spKYA72MMXN4YK)) factZ737IZ3TBXP2 h208
  exact h204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYVVYWOO3DBXY : ¬(TopologicalSpace.MetrizableSpace (spKYA72MMXN4YK)) := by
  have h210 : (CompactSpace (spKYA72MMXN4YK)) → (TopologicalSpace.MetrizableSpace (spKYA72MMXN4YK)) → (TopologyByExample.UniquelyHomogeneousSpace (spKYA72MMXN4YK)) → (DiscreteTopology (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1 h2 h3
    let : CompactSpace (spKYA72MMXN4YK) := h1
    let : TopologicalSpace.MetrizableSpace (spKYA72MMXN4YK) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spKYA72MMXN4YK) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (spKYA72MMXN4YK))
  have h209 : ¬(TopologicalSpace.MetrizableSpace (spKYA72MMXN4YK)) := propLogicIKPKEEQQCJIO (CompactSpace (spKYA72MMXN4YK)) (DiscreteTopology (spKYA72MMXN4YK)) (TopologicalSpace.MetrizableSpace (spKYA72MMXN4YK)) (TopologyByExample.UniquelyHomogeneousSpace (spKYA72MMXN4YK)) fact6XUGRG5R2R6J factJABW5O7GFBRT factRHSTYAX2KI6Y h210
  exact h209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7BIJCFAQEN3C : T0Space (spKYA72MMXN4YK) := by
  have h212 : (T1Space (spKYA72MMXN4YK)) → (T0Space (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1
    let : T1Space (spKYA72MMXN4YK) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (spKYA72MMXN4YK))
  have h211 : T0Space (spKYA72MMXN4YK) := propLogicOVQ5B3QYRHE2 (T0Space (spKYA72MMXN4YK)) (T1Space (spKYA72MMXN4YK)) factJEE7MVX2YQSP h212
  exact h211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionTDZT5IY3ECRS : Nonempty Circle := by
  have h215 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h215
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h217 : Nonempty unitInterval := inferInstance
  exact h217
private theorem factKRQ4HBG2PRVP : ¬(TopologyByExample.RigidSpace (Circle × unitInterval)) :=
  have _h216 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h218 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.fact5L5GDQRN34BW («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCMWHKACKH6OP : ¬(TopologyByExample.RigidSpace (spY3275DW3ZW7S)) := by
  have h220 : (((TopologyByExample.RigidSpace (spY3275DW3ZW7S)) → (TopologyByExample.RigidSpace (Circle × unitInterval))) ∧ ((TopologyByExample.RigidSpace (spY3275DW3ZW7S)) → (TopologyByExample.RigidSpace (spD2ZWSUEA372J)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := spD2ZWSUEA372J
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (spY3275DW3ZW7S)) → (TopologyByExample.RigidSpace (Circle × unitInterval))) ∧ ((TopologyByExample.RigidSpace (spY3275DW3ZW7S)) → (TopologyByExample.RigidSpace (spD2ZWSUEA372J))))
  have h213 : ¬(TopologyByExample.RigidSpace (spY3275DW3ZW7S)) := propLogicNACS6WE5I6RT (TopologyByExample.RigidSpace (spY3275DW3ZW7S)) (TopologyByExample.RigidSpace (Circle × unitInterval)) (TopologyByExample.RigidSpace (spD2ZWSUEA372J)) factKRQ4HBG2PRVP h220
  exact h213
private theorem factCIKWFC6WYNTR : ¬(TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval)) :=
  have _h223 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h224 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factGLFI637JXYDA («conditional_rule.product-finite-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factA2W66ZEDT4JZ : ¬(TopologyByExample.FiniteHomeomorphismGroup (spY3275DW3ZW7S)) := by
  have h226 : (((TopologyByExample.FiniteHomeomorphismGroup (spY3275DW3ZW7S)) → (TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (spY3275DW3ZW7S)) → (TopologyByExample.FiniteHomeomorphismGroup (spD2ZWSUEA372J)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := spD2ZWSUEA372J
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (spY3275DW3ZW7S)) → (TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (spY3275DW3ZW7S)) → (TopologyByExample.FiniteHomeomorphismGroup (spD2ZWSUEA372J))))
  have h221 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spY3275DW3ZW7S)) := propLogicNACS6WE5I6RT (TopologyByExample.FiniteHomeomorphismGroup (spY3275DW3ZW7S)) (TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval)) (TopologyByExample.FiniteHomeomorphismGroup (spD2ZWSUEA372J)) factCIKWFC6WYNTR h226
  exact h221
private theorem fact4W3BNRFUIDK5 : ¬(TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval)) :=
  have _h229 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h230 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factVSCMPKVDORVT («conditional_rule.product-countable-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCSC2QCZMQBAJ : ¬(TopologyByExample.CountableHomeomorphismGroup (spY3275DW3ZW7S)) := by
  have h232 : (((TopologyByExample.CountableHomeomorphismGroup (spY3275DW3ZW7S)) → (TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (spY3275DW3ZW7S)) → (TopologyByExample.CountableHomeomorphismGroup (spD2ZWSUEA372J)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := spD2ZWSUEA372J
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (spY3275DW3ZW7S)) → (TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (spY3275DW3ZW7S)) → (TopologyByExample.CountableHomeomorphismGroup (spD2ZWSUEA372J))))
  have h227 : ¬(TopologyByExample.CountableHomeomorphismGroup (spY3275DW3ZW7S)) := propLogicNACS6WE5I6RT (TopologyByExample.CountableHomeomorphismGroup (spY3275DW3ZW7S)) (TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval)) (TopologyByExample.CountableHomeomorphismGroup (spD2ZWSUEA372J)) fact4W3BNRFUIDK5 h232
  exact h227
private theorem factLDDG2JYIYKAR : ¬(TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval)) :=
  have _h235 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h236 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.fact5XGENBAJDT2P («conditional_rule.product-abelian-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZDVWBX4DP67W : ¬(TopologyByExample.AbelianHomeomorphismGroup (spY3275DW3ZW7S)) := by
  have h238 : (((TopologyByExample.AbelianHomeomorphismGroup (spY3275DW3ZW7S)) → (TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (spY3275DW3ZW7S)) → (TopologyByExample.AbelianHomeomorphismGroup (spD2ZWSUEA372J)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := spD2ZWSUEA372J
    exact («conditional_rule.sum-abelian-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.AbelianHomeomorphismGroup (spY3275DW3ZW7S)) → (TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (spY3275DW3ZW7S)) → (TopologyByExample.AbelianHomeomorphismGroup (spD2ZWSUEA372J))))
  have h233 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spY3275DW3ZW7S)) := propLogicNACS6WE5I6RT (TopologyByExample.AbelianHomeomorphismGroup (spY3275DW3ZW7S)) (TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval)) (TopologyByExample.AbelianHomeomorphismGroup (spD2ZWSUEA372J)) factLDDG2JYIYKAR h238
  exact h233
private theorem factLOX6MCWMYVFR : ¬(TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval)) :=
  have _h241 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h242 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factX3D5YINU6XVZ («conditional_rule.product-torsion-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTBOMUKB5Y26G : ¬(TopologyByExample.TorsionHomeomorphismGroup (spY3275DW3ZW7S)) := by
  have h244 : (((TopologyByExample.TorsionHomeomorphismGroup (spY3275DW3ZW7S)) → (TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (spY3275DW3ZW7S)) → (TopologyByExample.TorsionHomeomorphismGroup (spD2ZWSUEA372J)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := spD2ZWSUEA372J
    exact («conditional_rule.sum-torsion-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.TorsionHomeomorphismGroup (spY3275DW3ZW7S)) → (TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (spY3275DW3ZW7S)) → (TopologyByExample.TorsionHomeomorphismGroup (spD2ZWSUEA372J))))
  have h239 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spY3275DW3ZW7S)) := propLogicNACS6WE5I6RT (TopologyByExample.TorsionHomeomorphismGroup (spY3275DW3ZW7S)) (TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval)) (TopologyByExample.TorsionHomeomorphismGroup (spD2ZWSUEA372J)) factLOX6MCWMYVFR h244
  exact h239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQND4KW4IIBXJ : ¬(TopologyByExample.CompactOpenHomeoGroup (spY3275DW3ZW7S)) := by
  have h246 : (((TopologyByExample.CompactOpenHomeoGroup (spY3275DW3ZW7S)) → (TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (spY3275DW3ZW7S)) → (TopologyByExample.CompactOpenHomeoGroup (spD2ZWSUEA372J)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := spD2ZWSUEA372J
    exact («conditional_rule.sum-compact-open-homeo-group-reflects» (X := X) (Y := Y) : ((TopologyByExample.CompactOpenHomeoGroup (spY3275DW3ZW7S)) → (TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (spY3275DW3ZW7S)) → (TopologyByExample.CompactOpenHomeoGroup (spD2ZWSUEA372J))))
  have h245 : ¬(TopologyByExample.CompactOpenHomeoGroup (spY3275DW3ZW7S)) := propLogicJTINVRQPEKBV (TopologyByExample.CompactOpenHomeoGroup (spY3275DW3ZW7S)) (TopologyByExample.CompactOpenHomeoGroup (Circle × unitInterval)) (TopologyByExample.CompactOpenHomeoGroup (spD2ZWSUEA372J)) Shared00.factHHT4JDKN7YMF h246
  exact h245
private theorem factIVXFGWZB3ELY : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
private theorem factS4LGU2DRFLIA : PreconnectedSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factIVXFGWZB3ELY (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
private theorem factPBVHPKIU4UIR : PreconnectedSpace (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.fact7IOEVKABKI3D factS4LGU2DRFLIA (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionP3YEKET6ZBYM : Nonempty (Circle × unitInterval) := by
  have h253 : Nonempty Circle := conditionTDZT5IY3ECRS
  let : Nonempty Circle := h253
  have h254 : Nonempty unitInterval := conditionVFLEODVY2N7W
  let : Nonempty unitInterval := h254
  have h252 : Nonempty (Circle × unitInterval) := inferInstance
  exact h252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionIXJBNVXWCYD7 : Nonempty (spD2ZWSUEA372J) := by
  have h256 : Nonempty (spD2ZWSUEA372J) := ⟨⟨⟨0, 0⟩⟩⟩
  exact h256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factT4BELFJM27U7 : ¬(TopologyByExample.HomogeneousSpace (spY3275DW3ZW7S)) := by
  have h255 : Nonempty (Circle × unitInterval) := conditionP3YEKET6ZBYM
  have h257 : Nonempty (spD2ZWSUEA372J) := conditionIXJBNVXWCYD7
  have h258 : (((PreconnectedSpace (Circle × unitInterval)) → (TopologyByExample.AbelianHomeomorphismGroup (spD2ZWSUEA372J)) → (TopologyByExample.HomogeneousSpace (spY3275DW3ZW7S)) → (TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval)))) := by
    clear * - h255 h257
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := spD2ZWSUEA372J
    let : Nonempty (Circle × unitInterval) := h255
    let : Nonempty (spD2ZWSUEA372J) := h257
    exact («conditional_rule.sum-abelian-summand-not-homogeneous» (X := X) (Y := Y) : ((PreconnectedSpace (Circle × unitInterval)) → (TopologyByExample.AbelianHomeomorphismGroup (spD2ZWSUEA372J)) → (TopologyByExample.HomogeneousSpace (spY3275DW3ZW7S)) → (TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval))))
  have h247 : ¬(TopologyByExample.HomogeneousSpace (spY3275DW3ZW7S)) := propLogic3GK4HUUK5N3V (TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval)) (TopologyByExample.AbelianHomeomorphismGroup (spD2ZWSUEA372J)) (PreconnectedSpace (Circle × unitInterval)) (TopologyByExample.HomogeneousSpace (spY3275DW3ZW7S)) factPBVHPKIU4UIR Shared00.fact6ESMES743OH4 factLDDG2JYIYKAR h258
  exact h247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factI35FLUVU3BSZ : ¬(TopologyByExample.BihomogeneousSpace (spY3275DW3ZW7S)) := by
  have h260 : (TopologyByExample.BihomogeneousSpace (spY3275DW3ZW7S)) → (TopologyByExample.HomogeneousSpace (spY3275DW3ZW7S)) := by
    clear * -
    let X : Type _ := spY3275DW3ZW7S
    intro h1
    let : TopologyByExample.BihomogeneousSpace (spY3275DW3ZW7S) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (spY3275DW3ZW7S))
  have h259 : ¬(TopologyByExample.BihomogeneousSpace (spY3275DW3ZW7S)) := propLogicHSOW4744KAQM (TopologyByExample.BihomogeneousSpace (spY3275DW3ZW7S)) (TopologyByExample.HomogeneousSpace (spY3275DW3ZW7S)) factT4BELFJM27U7 h260
  exact h259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factU5RABOTJPQN5 : ¬(PreconnectedSpace (spY3275DW3ZW7S)) := by
  have h263 : Nonempty (Circle × unitInterval) := conditionP3YEKET6ZBYM
  have h264 : Nonempty (spD2ZWSUEA372J) := conditionIXJBNVXWCYD7
  have h265 : (((PreconnectedSpace (spY3275DW3ZW7S)) → False)) := by
    clear * - h263 h264
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := spD2ZWSUEA372J
    let : Nonempty (Circle × unitInterval) := h263
    let : Nonempty (spD2ZWSUEA372J) := h264
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (spY3275DW3ZW7S)) → False))
  have h262 : ¬(PreconnectedSpace (spY3275DW3ZW7S)) := propLogicR6E4PL2BOPDS (PreconnectedSpace (spY3275DW3ZW7S)) h265
  exact h262
private theorem factR4LJZUCV6ZKY : ¬(TotallySeparatedSpace (Circle × unitInterval)) :=
  have _h268 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h269 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic5AHXCUDKUIYD _ _ _ Shared00.fact53BZCRRL74LC («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDA244YKWDYKF : ¬(TotallySeparatedSpace (spY3275DW3ZW7S)) := by
  have h271 : ((TotallySeparatedSpace (spY3275DW3ZW7S)) ↔ (TotallySeparatedSpace (Circle × unitInterval)) ∧ (TotallySeparatedSpace (spD2ZWSUEA372J))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := spD2ZWSUEA372J
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (spY3275DW3ZW7S)) ↔ (TotallySeparatedSpace (Circle × unitInterval)) ∧ (TotallySeparatedSpace (spD2ZWSUEA372J)))
  have h266 : ¬(TotallySeparatedSpace (spY3275DW3ZW7S)) := propLogic6X4LPGK4BAIJ (TotallySeparatedSpace (spY3275DW3ZW7S)) (TotallySeparatedSpace (Circle × unitInterval)) (TotallySeparatedSpace (spD2ZWSUEA372J)) factR4LJZUCV6ZKY h271
  exact h266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUAGSWQDGPVV6 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spY3275DW3ZW7S)) := by
  have h272 : (TopologyByExample.StronglyTwoHomogeneousSpace (spY3275DW3ZW7S)) → (¬(PreconnectedSpace (spY3275DW3ZW7S))) → (TotallySeparatedSpace (spY3275DW3ZW7S)) := by
    clear * -
    let X : Type _ := spY3275DW3ZW7S
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (spY3275DW3ZW7S) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (spY3275DW3ZW7S))
  have h261 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spY3275DW3ZW7S)) := propLogicYFONIEFLNX4A (PreconnectedSpace (spY3275DW3ZW7S)) (TopologyByExample.StronglyTwoHomogeneousSpace (spY3275DW3ZW7S)) (TotallySeparatedSpace (spY3275DW3ZW7S)) factU5RABOTJPQN5 factDA244YKWDYKF h272
  exact h261
private theorem factVHBR5MCFZ5AJ : ¬(DiscreteTopology (Circle × unitInterval)) :=
  have _h276 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicAHLBXSEGHYIE _ _ Shared00.factUJDPTQDS4S74 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQON3KJKCLTJS : ¬(DiscreteTopology (spY3275DW3ZW7S)) := by
  have h278 : ((DiscreteTopology (spY3275DW3ZW7S)) ↔ (DiscreteTopology (Circle × unitInterval)) ∧ (DiscreteTopology (spD2ZWSUEA372J))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := spD2ZWSUEA372J
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (spY3275DW3ZW7S)) ↔ (DiscreteTopology (Circle × unitInterval)) ∧ (DiscreteTopology (spD2ZWSUEA372J)))
  have h274 : ¬(DiscreteTopology (spY3275DW3ZW7S)) := propLogic6X4LPGK4BAIJ (DiscreteTopology (spY3275DW3ZW7S)) (DiscreteTopology (Circle × unitInterval)) (DiscreteTopology (spD2ZWSUEA372J)) factVHBR5MCFZ5AJ h278
  exact h274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7QC7Y6HIHFUU : ¬(TopologyByExample.UniquelyHomogeneousSpace (spY3275DW3ZW7S)) := by
  have h279 : (TopologyByExample.UniquelyHomogeneousSpace (spY3275DW3ZW7S)) → (¬(PreconnectedSpace (spY3275DW3ZW7S))) → (DiscreteTopology (spY3275DW3ZW7S)) := by
    clear * -
    let X : Type _ := spY3275DW3ZW7S
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spY3275DW3ZW7S) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (spY3275DW3ZW7S))
  have h273 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spY3275DW3ZW7S)) := propLogicLWJE4IVQAAPA (PreconnectedSpace (spY3275DW3ZW7S)) (DiscreteTopology (spY3275DW3ZW7S)) (TopologyByExample.UniquelyHomogeneousSpace (spY3275DW3ZW7S)) factU5RABOTJPQN5 factQON3KJKCLTJS h279
  exact h273
private theorem factZ5YGNU5PGL6X : TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval) := TopologyByExample.circle_prod_unitInterval_finitelyManyOrbits
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJGLKGTFWRK6E : TopologyByExample.FinitelyManyOrbitsSpace (spY3275DW3ZW7S) := by
  have h281 : (TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval)) → (TopologyByExample.FinitelyManyOrbitsSpace (spD2ZWSUEA372J)) → (TopologyByExample.FinitelyManyOrbitsSpace (spY3275DW3ZW7S)) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := spD2ZWSUEA372J
    intro h1 h2
    let : TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval) := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace (spD2ZWSUEA372J) := h2
    exact («conditional_rule.sum-finitely-many-orbits» (X := X) (Y := Y) : TopologyByExample.FinitelyManyOrbitsSpace (spY3275DW3ZW7S))
  have h280 : TopologyByExample.FinitelyManyOrbitsSpace (spY3275DW3ZW7S) := propLogicNA4FZDH3CX7X (TopologyByExample.FinitelyManyOrbitsSpace (spY3275DW3ZW7S)) (TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval)) (TopologyByExample.FinitelyManyOrbitsSpace (spD2ZWSUEA372J)) factZ5YGNU5PGL6X Shared00.factM2YDUXESEJBR h281
  exact h280
private theorem factDLRY25YRGWL5 : ¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval)) := TopologyByExample.circle_prod_unitInterval_not_homogeneous
private theorem factE6T65M22NDRQ : ¬(TopologyByExample.OpenOrbitsSpace (Circle × unitInterval)) :=
  propLogicCEAWPNL42FWE _ _ _ factPBVHPKIU4UIR factDLRY25YRGWL5 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Circle × unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBUD76HVZLT2I : ¬(TopologyByExample.OpenOrbitsSpace (spY3275DW3ZW7S)) := by
  have h285 : ((TopologyByExample.OpenOrbitsSpace (spY3275DW3ZW7S)) ↔ (TopologyByExample.OpenOrbitsSpace (Circle × unitInterval)) ∧ (TopologyByExample.OpenOrbitsSpace (spD2ZWSUEA372J))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := spD2ZWSUEA372J
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (spY3275DW3ZW7S)) ↔ (TopologyByExample.OpenOrbitsSpace (Circle × unitInterval)) ∧ (TopologyByExample.OpenOrbitsSpace (spD2ZWSUEA372J)))
  have h282 : ¬(TopologyByExample.OpenOrbitsSpace (spY3275DW3ZW7S)) := propLogic6X4LPGK4BAIJ (TopologyByExample.OpenOrbitsSpace (spY3275DW3ZW7S)) (TopologyByExample.OpenOrbitsSpace (Circle × unitInterval)) (TopologyByExample.OpenOrbitsSpace (spD2ZWSUEA372J)) factE6T65M22NDRQ h285
  exact h282
private theorem factK6OV4BCKQJHV : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval)) :=
  have _h288 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h289 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicGLM7WZDV2DA5 _ _ _ Shared00.factBKJEVG7OKWW4 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7KTLD3BEYS5B : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spY3275DW3ZW7S)) := by
  have h291 : (((TopologyByExample.HomeomorphismFixedPointProperty (spY3275DW3ZW7S)) → (TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (spD2ZWSUEA372J)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := spD2ZWSUEA372J
    exact («conditional_rule.sum-hfpp-reflects» (X := X) (Y := Y) : ((TopologyByExample.HomeomorphismFixedPointProperty (spY3275DW3ZW7S)) → (TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (spD2ZWSUEA372J))))
  have h286 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spY3275DW3ZW7S)) := propLogic6XSIBGJM5SVG (TopologyByExample.HomeomorphismFixedPointProperty (spY3275DW3ZW7S)) (TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval)) (TopologyByExample.HomeomorphismFixedPointProperty (spD2ZWSUEA372J)) factK6OV4BCKQJHV Shared00.factFDBUQYQ5E3E5 h291
  exact h286
private theorem factTUXUVAZD7S7E : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval)) :=
  propLogicBTI3WTX5LYSO _ _ factE6T65M22NDRQ (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Circle × unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factN3L5OLPCL5KY : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spY3275DW3ZW7S)) := by
  have h295 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (spY3275DW3ZW7S)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (spD2ZWSUEA372J))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := spD2ZWSUEA372J
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (spY3275DW3ZW7S)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (spD2ZWSUEA372J)))
  have h292 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spY3275DW3ZW7S)) := propLogic6X4LPGK4BAIJ (TopologyByExample.StronglyLocallyHomogeneousSpace (spY3275DW3ZW7S)) (TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval)) (TopologyByExample.StronglyLocallyHomogeneousSpace (spD2ZWSUEA372J)) factTUXUVAZD7S7E h295
  exact h292
private theorem factCXLT2KSOIZ5H : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
private theorem factMKMWRJW6O4OG : SecondCountableTopology unitInterval :=
  propLogic2ONNXVYZFURY _ _ factCXLT2KSOIZ5H (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
private theorem factIXWVKI57XSFA : SecondCountableTopology (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factZMIH2WLE7WN7 factMKMWRJW6O4OG (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKCZBCUKWDDP2 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spY3275DW3ZW7S)) := by
  have h301 : (((SecondCountableTopology (Circle × unitInterval)) → (SecondCountableTopology (spD2ZWSUEA372J)) → (TopologyByExample.CountableDenseHomogeneousSpace (spY3275DW3ZW7S)) → (Countable (Circle × unitInterval)) → (DiscreteTopology (Circle × unitInterval))) ∧ ((SecondCountableTopology (Circle × unitInterval)) → (SecondCountableTopology (spD2ZWSUEA372J)) → (TopologyByExample.CountableDenseHomogeneousSpace (spY3275DW3ZW7S)) → (Countable (spD2ZWSUEA372J)) → (DiscreteTopology (spD2ZWSUEA372J)))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := spD2ZWSUEA372J
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology (Circle × unitInterval)) → (SecondCountableTopology (spD2ZWSUEA372J)) → (TopologyByExample.CountableDenseHomogeneousSpace (spY3275DW3ZW7S)) → (Countable (Circle × unitInterval)) → (DiscreteTopology (Circle × unitInterval))) ∧ ((SecondCountableTopology (Circle × unitInterval)) → (SecondCountableTopology (spD2ZWSUEA372J)) → (TopologyByExample.CountableDenseHomogeneousSpace (spY3275DW3ZW7S)) → (Countable (spD2ZWSUEA372J)) → (DiscreteTopology (spD2ZWSUEA372J))))
  have h296 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spY3275DW3ZW7S)) := propLogic32KA62QMV477 (Countable (Circle × unitInterval)) (Countable (spD2ZWSUEA372J)) (TopologyByExample.CountableDenseHomogeneousSpace (spY3275DW3ZW7S)) (DiscreteTopology (Circle × unitInterval)) (DiscreteTopology (spD2ZWSUEA372J)) (SecondCountableTopology (Circle × unitInterval)) (SecondCountableTopology (spD2ZWSUEA372J)) factIXWVKI57XSFA Shared00.factKIN5EUIS6TMF Shared00.factNCVOABNUM7JX Shared00.factIT5QGQEEZWQH h301
  exact h296
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXEKBHXQL6LQ5 : ¬(CompletelyRegularSpace (spY3275DW3ZW7S)) := by
  have h304 : ((CompletelyRegularSpace (spY3275DW3ZW7S)) ↔ (CompletelyRegularSpace (Circle × unitInterval)) ∧ (CompletelyRegularSpace (spD2ZWSUEA372J))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := spD2ZWSUEA372J
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (spY3275DW3ZW7S)) ↔ (CompletelyRegularSpace (Circle × unitInterval)) ∧ (CompletelyRegularSpace (spD2ZWSUEA372J)))
  have h303 : ¬(CompletelyRegularSpace (spY3275DW3ZW7S)) := propLogicFV2LFWBCLOWO (CompletelyRegularSpace (spY3275DW3ZW7S)) (CompletelyRegularSpace (Circle × unitInterval)) (CompletelyRegularSpace (spD2ZWSUEA372J)) Shared00.fact63T6UYV2LZ2A h304
  exact h303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZRFFW24NJAGO : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spY3275DW3ZW7S)) := by
  have h305 : (TopologyByExample.AdmitsTopologicalGroupStructure (spY3275DW3ZW7S)) → (CompletelyRegularSpace (spY3275DW3ZW7S)) := by
    clear * -
    let X : Type _ := spY3275DW3ZW7S
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (spY3275DW3ZW7S) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (spY3275DW3ZW7S))
  have h302 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spY3275DW3ZW7S)) := propLogicHSOW4744KAQM (TopologyByExample.AdmitsTopologicalGroupStructure (spY3275DW3ZW7S)) (CompletelyRegularSpace (spY3275DW3ZW7S)) factXEKBHXQL6LQ5 h305
  exact h302
private theorem factPWAVRZOKONXE : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
private theorem factSS6P6ERTSIAR : T2Space unitInterval :=
  propLogic2ONNXVYZFURY _ _ factPWAVRZOKONXE (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
private theorem factG5PJV4MCKXPT : T1Space unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factSS6P6ERTSIAR (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
private theorem factKLGINKHKFCX2 : T1Space (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factOVXCWNN4WN4W factG5PJV4MCKXPT (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7UUDSYT3PCMH : T1Space (spY3275DW3ZW7S) := by
  have h313 : ((T1Space (spY3275DW3ZW7S)) ↔ (T1Space (Circle × unitInterval)) ∧ (T1Space (spD2ZWSUEA372J))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := spD2ZWSUEA372J
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (spY3275DW3ZW7S)) ↔ (T1Space (Circle × unitInterval)) ∧ (T1Space (spD2ZWSUEA372J)))
  have h306 : T1Space (spY3275DW3ZW7S) := propLogicEZ2KJRZJYXM4 (T1Space (spY3275DW3ZW7S)) (T1Space (Circle × unitInterval)) (T1Space (spD2ZWSUEA372J)) factKLGINKHKFCX2 Shared00.factPYRFGZ3IZ5MH h313
  exact h306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNKPST4FKB43G : ¬(T2Space (spY3275DW3ZW7S)) := by
  have h315 : ((T2Space (spY3275DW3ZW7S)) ↔ (T2Space (Circle × unitInterval)) ∧ (T2Space (spD2ZWSUEA372J))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := spD2ZWSUEA372J
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (spY3275DW3ZW7S)) ↔ (T2Space (Circle × unitInterval)) ∧ (T2Space (spD2ZWSUEA372J)))
  have h314 : ¬(T2Space (spY3275DW3ZW7S)) := propLogicFV2LFWBCLOWO (T2Space (spY3275DW3ZW7S)) (T2Space (Circle × unitInterval)) (T2Space (spD2ZWSUEA372J)) Shared00.factIZW72JJMVT4V h315
  exact h314
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBP7PPEZ7CMHC : ¬(CompactSpace (spY3275DW3ZW7S)) := by
  have h317 : ((CompactSpace (spY3275DW3ZW7S)) ↔ (CompactSpace (Circle × unitInterval)) ∧ (CompactSpace (spD2ZWSUEA372J))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := spD2ZWSUEA372J
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (spY3275DW3ZW7S)) ↔ (CompactSpace (Circle × unitInterval)) ∧ (CompactSpace (spD2ZWSUEA372J)))
  have h316 : ¬(CompactSpace (spY3275DW3ZW7S)) := propLogicFV2LFWBCLOWO (CompactSpace (spY3275DW3ZW7S)) (CompactSpace (Circle × unitInterval)) (CompactSpace (spD2ZWSUEA372J)) Shared00.factZXMNPP5GK5O7 h317
  exact h316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHW5E62SR6R6L : ¬(TopologicalSpace.MetrizableSpace (spY3275DW3ZW7S)) := by
  have h319 : ((TopologicalSpace.MetrizableSpace (spY3275DW3ZW7S)) ↔ (TopologicalSpace.MetrizableSpace (Circle × unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (spD2ZWSUEA372J))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := spD2ZWSUEA372J
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (spY3275DW3ZW7S)) ↔ (TopologicalSpace.MetrizableSpace (Circle × unitInterval)) ∧ (TopologicalSpace.MetrizableSpace (spD2ZWSUEA372J)))
  have h318 : ¬(TopologicalSpace.MetrizableSpace (spY3275DW3ZW7S)) := propLogicFV2LFWBCLOWO (TopologicalSpace.MetrizableSpace (spY3275DW3ZW7S)) (TopologicalSpace.MetrizableSpace (Circle × unitInterval)) (TopologicalSpace.MetrizableSpace (spD2ZWSUEA372J)) Shared00.factEJJFYRDH7R24 h319
  exact h318
private theorem factP533VYPSJPCE : ¬(Finite (Circle × unitInterval)) :=
  have _h322 : Nonempty Circle := conditionTDZT5IY3ECRS
  have _h323 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogic5AHXCUDKUIYD _ _ _ Shared00.factJETZUMMSPDJB («conditional_rule.product-finite» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDOKKJZ5WHMTA : ¬(Finite (spY3275DW3ZW7S)) := by
  have h325 : ((Finite (spY3275DW3ZW7S)) ↔ (Finite (Circle × unitInterval)) ∧ (Finite (spD2ZWSUEA372J))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := spD2ZWSUEA372J
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (spY3275DW3ZW7S)) ↔ (Finite (Circle × unitInterval)) ∧ (Finite (spD2ZWSUEA372J)))
  have h320 : ¬(Finite (spY3275DW3ZW7S)) := propLogic6X4LPGK4BAIJ (Finite (spY3275DW3ZW7S)) (Finite (Circle × unitInterval)) (Finite (spD2ZWSUEA372J)) factP533VYPSJPCE h325
  exact h320
private theorem factRUTNTL5GGJM3 : T0Space unitInterval :=
  propLogic2ONNXVYZFURY _ _ factIVXFGWZB3ELY (fun _ ↦ «conditional_rule.fixed-point-property-implies-t0» (X := (unitInterval)))
private theorem factR4YAZVKCM2SQ : T0Space (Circle × unitInterval) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factHJL5TOA66M42 factRUTNTL5GGJM3 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYCXTBXMBXXW7 : T0Space (spY3275DW3ZW7S) := by
  have h331 : ((T0Space (spY3275DW3ZW7S)) ↔ (T0Space (Circle × unitInterval)) ∧ (T0Space (spD2ZWSUEA372J))) := by
    clear * -
    let X : Type _ := Circle × unitInterval
    let Y : Type _ := spD2ZWSUEA372J
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (spY3275DW3ZW7S)) ↔ (T0Space (Circle × unitInterval)) ∧ (T0Space (spD2ZWSUEA372J)))
  have h326 : T0Space (spY3275DW3ZW7S) := propLogicEZ2KJRZJYXM4 (T0Space (spY3275DW3ZW7S)) (T0Space (Circle × unitInterval)) (T0Space (spD2ZWSUEA372J)) factR4YAZVKCM2SQ Shared00.fact2DVPFTSIWXY7 h331
  exact h326
private theorem factUEKXXJ6GILN2 : ¬(TopologyByExample.RigidSpace (spYVUAVUG6IUMD)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factHOOC6ICAGLFC («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact7EPFOR3DCJC2 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spYVUAVUG6IUMD)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factMHW7LCPZ676V («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem factXEX3UUWZBULD : ¬(TopologyByExample.CountableHomeomorphismGroup (spYVUAVUG6IUMD)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factCEFDYPNAXD5I («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem factMYNTVYZ7GSZE : ¬(TopologyByExample.AbelianHomeomorphismGroup (spYVUAVUG6IUMD)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factG6VX4MAGOAPC («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem factMSGQ5P73MGLW : ¬(TopologyByExample.TorsionHomeomorphismGroup (spYVUAVUG6IUMD)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factSYIHSXRXKQKS («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem factIZAD6UVLI4UT : ¬(TopologyByExample.CompactOpenHomeoGroup (spYVUAVUG6IUMD)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factMRH5ZYG2GP5W («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact5KSVQIRVJDKH : CompletelyRegularSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factMEAHXZOEB3PN (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact2EDU6DDJVZB7 : RegularSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic2ONNXVYZFURY _ _ fact5KSVQIRVJDKH (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factJNZM4KSPUMFY : WeaklyLocallyCompactSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic2ONNXVYZFURY _ _ Shared00.factUPZMMXAU2WGX (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factRNFYW753B43O : LocallyCompactSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogicNA4FZDH3CX7X _ _ _ fact2EDU6DDJVZB7 factJNZM4KSPUMFY (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionUDPJ2WKFMHK2 : Nonempty TopologyByExample.CantorCubeContinuum.Space := by
  have h353 : Nonempty TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.nonempty
  exact h353
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionAP6WOTVCTF3J : Nonempty ℚ := by
  have h355 : Nonempty ℚ := inferInstance
  exact h355
private theorem fact52UE6YIQE4O6 : ¬(TopologyByExample.HomogeneousSpace (spYVUAVUG6IUMD)) :=
  have _h354 : Nonempty TopologyByExample.CantorCubeContinuum.Space := conditionUDPJ2WKFMHK2
  have _h356 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicVSCBQ75JP7AR _ _ _ _ _ factRNFYW753B43O Shared00.factLHNDMJ4TZGKV («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem factPJKVCPOGXHYW : ¬(TopologyByExample.BihomogeneousSpace (spYVUAVUG6IUMD)) :=
  propLogicHSOW4744KAQM _ _ fact52UE6YIQE4O6 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spYVUAVUG6IUMD)))
private theorem factOBQBYTSUMIGR : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spYVUAVUG6IUMD)) :=
  propLogicBTI3WTX5LYSO _ _ factPJKVCPOGXHYW (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (spYVUAVUG6IUMD)))
private theorem factXVQ7YILEQQLL : ¬(PreconnectedSpace (spYVUAVUG6IUMD)) :=
  have _h364 : Nonempty TopologyByExample.CantorCubeContinuum.Space := conditionUDPJ2WKFMHK2
  have _h365 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem factHTQUY3J6ZW75 : ¬(DiscreteTopology (spYVUAVUG6IUMD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factX7PIX676BYQG («conditional_rule.sum-discrete» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem factXH47KAOB5WRY : ¬(TopologyByExample.UniquelyHomogeneousSpace (spYVUAVUG6IUMD)) :=
  propLogicLWJE4IVQAAPA _ _ _ factXVQ7YILEQQLL factHTQUY3J6ZW75 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spYVUAVUG6IUMD)) (h2 := h2))
private theorem factERPCPDEI5TH7 : TopologyByExample.FinitelyManyOrbitsSpace (spYVUAVUG6IUMD) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.fact34K6R5JDGI2U Shared00.fact5LPXRI2PJLQO (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem factP2FRCOUJGSLE : TopologyByExample.OpenOrbitsSpace (spYVUAVUG6IUMD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact7G4LY6F377PI Shared00.factCAS2FOGCFRA2 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem factHFC4IK5BN75J : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spYVUAVUG6IUMD)) :=
  propLogic6XSIBGJM5SVG _ _ _ Shared00.factYU3AAZ2E7IHE Shared00.factW6TLUGK3QQ6P («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem fact2EEZGCSAYVHD : TopologyByExample.StronglyLocallyHomogeneousSpace (spYVUAVUG6IUMD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factIW7P4XLNJLGF Shared00.factP34UYUP44HC3 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem factJHYAFNOYRYFB : TopologyByExample.NowhereLocallyCompactSpace ℚ :=
  propLogicM2RSJAKNBKPA _ _ _ Shared00.factWEGJ4443DYAA Shared00.factRVAMTTVJRMPG (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (ℚ)) (h2 := h2))
private theorem factZP2C646ZM4MV : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spYVUAVUG6IUMD)) :=
  propLogicRYZR3Y7QGOGD _ _ _ _ _ _ _ _ _ _ Shared00.factJ665OG7JBF63 Shared00.factE5SETYVESSJA factRNFYW753B43O factJHYAFNOYRYFB factELCI73MRWDRH («conditional_rule.sum-lc-nlc-symmetry» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem factZKVNJBTQ3S5V : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spYVUAVUG6IUMD)) :=
  propLogicHSOW4744KAQM _ _ factPJKVCPOGXHYW (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spYVUAVUG6IUMD)))
private theorem fact2MBY5JED3HWW : T1Space (spYVUAVUG6IUMD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factWZ3LHVPPEI7E Shared00.fact4SCEPGJRVRKA («conditional_rule.sum-t1» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem factDB2TSBEF2BFU : T2Space (spYVUAVUG6IUMD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factWIIELJ43IZT6 Shared00.factSBGRYH22XIHE («conditional_rule.sum-t2» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem factXQ7OQEUDTHGC : ¬(CompactSpace (spYVUAVUG6IUMD)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factTHHTKWQCMWS4 («conditional_rule.sum-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem factUJUSWPH3JPX4 : ¬(TopologicalSpace.MetrizableSpace (spYVUAVUG6IUMD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact75JGGIZD5RSJ («conditional_rule.sum-metrizable» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem factA42DUXKRODF7 : ¬(Finite (spYVUAVUG6IUMD)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factBQPRXUJEFK7W («conditional_rule.sum-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem factW4DR2ZSYEC2J : T0Space (spYVUAVUG6IUMD) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact63YPOAU5RNYS Shared00.factIOM4M4HLG6WU («conditional_rule.sum-t0» (X := (TopologyByExample.CantorCubeContinuum.Space)) (Y := (ℚ)))
private theorem factKEIEEU6M2CFL : ¬(TopologyByExample.RigidSpace (spCPHRIJRGVSCT)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factT2OETKWZDQXY («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factMFTQ6D3KZZ3W : ¬(TopologyByExample.FiniteHomeomorphismGroup (spCPHRIJRGVSCT)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factSI6KYHRGPAAV («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factN56IFBYONVKF : ¬(TopologyByExample.CountableHomeomorphismGroup (spCPHRIJRGVSCT)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factWN7XC62U3HIZ («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact6AR7FVMMVSG6 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spCPHRIJRGVSCT)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.fact6PZ2CYFNZ763 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact243AYQJXLP5H : ¬(TopologyByExample.TorsionHomeomorphismGroup (spCPHRIJRGVSCT)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factQGMYVE2D5JXA («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factB2KRZEED2C5Z : ¬(TopologyByExample.CompactOpenHomeoGroup (spCPHRIJRGVSCT)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factGGWRXHIC62J2 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLMFMKNSDCFTR : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h409 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h409
private theorem factXLWZFKCWYYHJ : ¬(TopologyByExample.HomogeneousSpace (spCPHRIJRGVSCT)) :=
  have _h410 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h411 : Nonempty TopologyByExample.CantorCubeContinuum.Space := conditionUDPJ2WKFMHK2
  propLogic34STBRGUWUMU _ _ _ _ _ Shared00.factU7EIR3FDZGPU factRNFYW753B43O («conditional_rule.sum-mismatch-not-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factUST4C2TU4UQV : ¬(TopologyByExample.BihomogeneousSpace (spCPHRIJRGVSCT)) :=
  propLogicHSOW4744KAQM _ _ factXLWZFKCWYYHJ (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spCPHRIJRGVSCT)))
private theorem factG7WC6QRCWJQM : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spCPHRIJRGVSCT)) :=
  propLogicBTI3WTX5LYSO _ _ factUST4C2TU4UQV (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (spCPHRIJRGVSCT)))
private theorem factSH6B3JJ7AOSP : ¬(PreconnectedSpace (spCPHRIJRGVSCT)) :=
  have _h419 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h420 : Nonempty TopologyByExample.CantorCubeContinuum.Space := conditionUDPJ2WKFMHK2
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem fact5P3CYUHOKTMI : ¬(DiscreteTopology (spCPHRIJRGVSCT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQDH6AOJTMZWH («conditional_rule.sum-discrete» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factAXDHHYZKZNY2 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spCPHRIJRGVSCT)) :=
  propLogicLWJE4IVQAAPA _ _ _ factSH6B3JJ7AOSP fact5P3CYUHOKTMI (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spCPHRIJRGVSCT)) (h2 := h2))
private theorem fact2EBWN3G5PXWO : TopologyByExample.FinitelyManyOrbitsSpace (spCPHRIJRGVSCT) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factQSF6EYBNHR3I Shared00.fact34K6R5JDGI2U (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factANHA5JJYBRXV : TopologyByExample.OpenOrbitsSpace (spCPHRIJRGVSCT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factDY2QQQKSG7ZQ Shared00.fact7G4LY6F377PI («conditional_rule.sum-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factFFMGPTMBGIBZ : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spCPHRIJRGVSCT)) :=
  propLogic7W43GSPUHTQD _ _ _ Shared00.factDO7UM62I33SA Shared00.factYU3AAZ2E7IHE («conditional_rule.sum-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factDQI2SNBOTAAX : TopologyByExample.StronglyLocallyHomogeneousSpace (spCPHRIJRGVSCT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factDTZJAAOB7JCX Shared00.factIW7P4XLNJLGF («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factYDNKTYMKC7GR : ¬(TopologicalSpace.SeparableSpace (spCPHRIJRGVSCT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factFIKQ2BBQSTRE («conditional_rule.sum-separable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factBQU55VUT35TT : TopologyByExample.CountableDenseHomogeneousSpace (spCPHRIJRGVSCT) :=
  propLogicCMPIRBUYC3IY _ _ factYDNKTYMKC7GR (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spCPHRIJRGVSCT)) (h1 := h1))
private theorem factQNMZZJYTQUOW : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spCPHRIJRGVSCT)) :=
  propLogicHSOW4744KAQM _ _ factUST4C2TU4UQV (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spCPHRIJRGVSCT)))
private theorem factNULS5YXVZAWQ : T1Space (spCPHRIJRGVSCT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZRHZEX2EPO5S Shared00.factWZ3LHVPPEI7E («conditional_rule.sum-t1» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factW2DASF766PWX : T2Space (spCPHRIJRGVSCT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factTDS56W6IHSKK Shared00.factWIIELJ43IZT6 («conditional_rule.sum-t2» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factDPLEZZDHMWBW : ¬(CompactSpace (spCPHRIJRGVSCT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQK3BAC6JLWFY («conditional_rule.sum-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factH5FJCO64ULDZ : ¬(TopologicalSpace.MetrizableSpace (spCPHRIJRGVSCT)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.fact75JGGIZD5RSJ («conditional_rule.sum-metrizable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factC5SZM3LIGWQ4 : ¬(Finite (spCPHRIJRGVSCT)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBBTIUWRM7AVC («conditional_rule.sum-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factRYX4S3Z3FZAI : T0Space (spCPHRIJRGVSCT) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFBQU5KX725OI Shared00.fact63YPOAU5RNYS («conditional_rule.sum-t0» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (TopologyByExample.CantorCubeContinuum.Space)))
private theorem factWDK2M6YVUQUQ : ¬(TopologyByExample.RigidSpace ((Unit) ⊕ (ℚ))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factTRGBMFEKJIF7 («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (ℚ)))
private theorem factQYDYYYGODGAD : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (ℚ))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact7EQINWRP472L («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (ℚ)))
private theorem factMX3QYQ3E7CTA : ¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (ℚ))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factNDGUE3DKGF5B («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (ℚ)))
private theorem factYJP7D7DUW27R : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (ℚ))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factVB3OQEJ4QTZB («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (ℚ)))
private theorem factTC3RCYRP2QQM : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (ℚ))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factSYIHSXRXKQKS («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (ℚ)))
private theorem factYVH5X4MR2KH4 : ¬(TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (ℚ))) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factMRH5ZYG2GP5W («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (Unit)) (Y := (ℚ)))
private theorem factZQSFFM3NNBZF : LocallyConnectedSpace Unit :=
  propLogic2ONNXVYZFURY _ _ Shared00.fact7RZSVCYMOY77 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5OMHYXXV3FMG : Nonempty Unit := by
  have h466 : Nonempty Unit := inferInstance
  exact h466
private theorem factPMC2RFCOBELH : ¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (ℚ))) :=
  have _h467 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h468 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicWRSDH7H7KJWP _ _ _ factZQSFFM3NNBZF Shared00.factVIZ4LUZ36OJC («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (Unit)) (Y := (ℚ)))
private theorem factCC2NJ2DB7UVN : ¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (ℚ))) :=
  propLogicHSOW4744KAQM _ _ factPMC2RFCOBELH (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Unit) ⊕ (ℚ))))
private theorem factWS2J2M2FAW76 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (ℚ))) :=
  propLogicBTI3WTX5LYSO _ _ factCC2NJ2DB7UVN (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := ((Unit) ⊕ (ℚ))))
private theorem factIF4PH5UTVNQN : ¬(PreconnectedSpace ((Unit) ⊕ (ℚ))) :=
  have _h476 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h477 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (ℚ)))
private theorem factPRREBRCOMEIP : ¬(DiscreteTopology ((Unit) ⊕ (ℚ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.fact2YZ2OCMPAORA («conditional_rule.sum-discrete» (X := (Unit)) (Y := (ℚ)))
private theorem factNP7ZV3LT3MJ6 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (ℚ))) :=
  propLogicLWJE4IVQAAPA _ _ _ factIF4PH5UTVNQN factPRREBRCOMEIP (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Unit) ⊕ (ℚ))) (h2 := h2))
private theorem factNRQDI5MOPXON : TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (ℚ)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factOLGLR5ZMB4EB Shared00.fact5LPXRI2PJLQO (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (ℚ)))
private theorem factAN7VP7MH344Y : TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (ℚ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factIQA5ETZ4WE6D Shared00.factCAS2FOGCFRA2 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (ℚ)))
private theorem fact4BGS33EDXEHS : TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (ℚ)) :=
  have _h487 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h488 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicGY2CZYN4FBJT _ _ _ _ Shared00.fact56263QZYBQ4A Shared00.factVI2MFZXAHSYN Shared00.factFBRNOJCSJBAO («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (ℚ)))
private theorem factN6LHXCJUTSCA : TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (ℚ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factJ6SKHGAGWVHS Shared00.factP34UYUP44HC3 («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (ℚ)))
private theorem fact6YZGXLAQUN5A : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (ℚ))) :=
  propLogic32KA62QMV477 _ _ _ _ _ _ _ Shared00.factOKPNDP4FG3A3 Shared00.factCZGV3FIIUJKG Shared00.factPTULVT4EMLJ2 Shared00.fact2YZ2OCMPAORA («conditional_rule.sum-countable-cdh-discrete» (X := (Unit)) (Y := (ℚ)))
private theorem factD34PMP4CTVHF : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (ℚ))) :=
  propLogicHSOW4744KAQM _ _ factCC2NJ2DB7UVN (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Unit) ⊕ (ℚ))))
private theorem factCVPF5R7LR4ZC : T1Space ((Unit) ⊕ (ℚ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factGXCD5IOTW6PQ Shared00.fact4SCEPGJRVRKA («conditional_rule.sum-t1» (X := (Unit)) (Y := (ℚ)))
private theorem factPLPGD7IO2FP7 : T2Space ((Unit) ⊕ (ℚ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact3FCIORDIKNBW Shared00.factSBGRYH22XIHE («conditional_rule.sum-t2» (X := (Unit)) (Y := (ℚ)))
private theorem factJEMLSDL6FQQB : ¬(CompactSpace ((Unit) ⊕ (ℚ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factTHHTKWQCMWS4 («conditional_rule.sum-compact» (X := (Unit)) (Y := (ℚ)))
private theorem factVPM36Z67JELK : TopologicalSpace.MetrizableSpace ((Unit) ⊕ (ℚ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factFMB24NQOEDL6 Shared00.fact4H27NW7CKQTJ («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (ℚ)))
private theorem factCHYYQ7DCLFUH : ¬(Finite ((Unit) ⊕ (ℚ))) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factFZLFXRBMOZVK («conditional_rule.sum-finite» (X := (Unit)) (Y := (ℚ)))
private theorem factVV4EHA2ALJZJ : T0Space ((Unit) ⊕ (ℚ)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact4D5NKS2MQEVE Shared00.factIOM4M4HLG6WU («conditional_rule.sum-t0» (X := (Unit)) (Y := (ℚ)))
private theorem factVABM4GO5DVIF : ¬(TopologyByExample.RigidSpace (spQBY3I3ZQDUXG)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factT2OETKWZDQXY («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem factBXDOCMUMI4DZ : ¬(TopologyByExample.FiniteHomeomorphismGroup (spQBY3I3ZQDUXG)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factSI6KYHRGPAAV («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem factDGMQX5BNC3QL : ¬(TopologyByExample.CountableHomeomorphismGroup (spQBY3I3ZQDUXG)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factWN7XC62U3HIZ («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem factDU7LIKJUW2JX : ¬(TopologyByExample.AbelianHomeomorphismGroup (spQBY3I3ZQDUXG)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.fact6PZ2CYFNZ763 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem factJLNCXPEBR5XR : ¬(TopologyByExample.TorsionHomeomorphismGroup (spQBY3I3ZQDUXG)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factQGMYVE2D5JXA («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact2VYGSFEJMNPT : ¬(TopologyByExample.CompactOpenHomeoGroup (spQBY3I3ZQDUXG)) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factGGWRXHIC62J2 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem factOQE2M4NAXDNW : ¬(TopologyByExample.HomogeneousSpace (spQBY3I3ZQDUXG)) :=
  have _h521 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h522 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicQWYIEXF7PNPU _ _ _ Shared00.factCW4TX75IATJ4 factZQSFFM3NNBZF («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem factHER2LTZJGR3F : ¬(TopologyByExample.BihomogeneousSpace (spQBY3I3ZQDUXG)) :=
  propLogicHSOW4744KAQM _ _ factOQE2M4NAXDNW (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spQBY3I3ZQDUXG)))
private theorem fact6GXBRR7RV6BH : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spQBY3I3ZQDUXG)) :=
  propLogicBTI3WTX5LYSO _ _ factHER2LTZJGR3F (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (spQBY3I3ZQDUXG)))
private theorem factVGLJ6YMM3VBI : ¬(PreconnectedSpace (spQBY3I3ZQDUXG)) :=
  have _h530 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h531 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem factGWTHSBK4O6U6 : ¬(DiscreteTopology (spQBY3I3ZQDUXG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQDH6AOJTMZWH («conditional_rule.sum-discrete» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem factMPFNH5P3KKOT : ¬(TopologyByExample.UniquelyHomogeneousSpace (spQBY3I3ZQDUXG)) :=
  propLogicLWJE4IVQAAPA _ _ _ factVGLJ6YMM3VBI factGWTHSBK4O6U6 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spQBY3I3ZQDUXG)) (h2 := h2))
private theorem factGZLTPIGMWD7O : TopologyByExample.FinitelyManyOrbitsSpace (spQBY3I3ZQDUXG) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factQSF6EYBNHR3I Shared00.factOLGLR5ZMB4EB (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem factJTO7OTFKAIGK : TopologyByExample.OpenOrbitsSpace (spQBY3I3ZQDUXG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factDY2QQQKSG7ZQ Shared00.factIQA5ETZ4WE6D («conditional_rule.sum-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2K6KRVR2LTCO : Nontrivial (WithDiscreteTopology ℝ) := by
  have h542 : Nontrivial (WithDiscreteTopology ℝ) := inferInstance
  exact h542
private theorem factXGJKAHKRT735 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → WithDiscreteTopology ℝ)) :=
  have _h543 : Nontrivial (WithDiscreteTopology ℝ) := condition2K6KRVR2LTCO
  propLogicARDEPOENCL2G _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (WithDiscreteTopology ℝ)))
private theorem factHIMCXURNJXHI : TopologyByExample.HomeomorphismFixedPointProperty (spQBY3I3ZQDUXG) :=
  have _h545 : Nonempty (ℕ → WithDiscreteTopology ℝ) := conditionLMFMKNSDCFTR
  have _h546 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicGY2CZYN4FBJT _ _ _ _ Shared00.fact56263QZYBQ4A Shared00.factVI2MFZXAHSYN factXGJKAHKRT735 («conditional_rule.sum-nd-hfpp-right» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact4NYWU3VY3ME3 : TopologyByExample.StronglyLocallyHomogeneousSpace (spQBY3I3ZQDUXG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factDTZJAAOB7JCX Shared00.factJ6SKHGAGWVHS («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem factMIOHWJBHFC4V : TopologyByExample.CountableDenseHomogeneousSpace (spQBY3I3ZQDUXG) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factRVFYDAIE7BQS Shared00.factMX2RCWVFLGQL (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact3I26IPEI4W5X : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spQBY3I3ZQDUXG)) :=
  propLogicHSOW4744KAQM _ _ factHER2LTZJGR3F (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spQBY3I3ZQDUXG)))
private theorem factHTFMB6YGLPGP : T1Space (spQBY3I3ZQDUXG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factZRHZEX2EPO5S Shared00.factGXCD5IOTW6PQ («conditional_rule.sum-t1» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem factRMY5KKDATYVP : T2Space (spQBY3I3ZQDUXG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factTDS56W6IHSKK Shared00.fact3FCIORDIKNBW («conditional_rule.sum-t2» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem factD5S5FQAIEUUJ : ¬(CompactSpace (spQBY3I3ZQDUXG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factQK3BAC6JLWFY («conditional_rule.sum-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem factT2ZYNOIK2RMY : TopologicalSpace.MetrizableSpace (spQBY3I3ZQDUXG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factVFHU6BQV4GG2 Shared00.factFMB24NQOEDL6 («conditional_rule.sum-metrizable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem factDFZLOTBETEJA : ¬(Finite (spQBY3I3ZQDUXG)) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBBTIUWRM7AVC («conditional_rule.sum-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem factJYZUZ5MTC7PY : T0Space (spQBY3I3ZQDUXG) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFBQU5KX725OI Shared00.fact4D5NKS2MQEVE («conditional_rule.sum-t0» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4IYOL7FNWDPM : ¬(TopologyByExample.RigidSpace (spGXDCMVFTVCNV)) := by
  have h567 : ((TopologyByExample.RigidSpace (spGXDCMVFTVCNV)) ↔ (TopologyByExample.RigidSpace (spKYA72MMXN4YK))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (spGXDCMVFTVCNV)) ↔ (TopologyByExample.RigidSpace (spKYA72MMXN4YK)))
  have h566 : ¬(TopologyByExample.RigidSpace (spGXDCMVFTVCNV)) := propLogic65OWCPMFE6TS (TopologyByExample.RigidSpace (spGXDCMVFTVCNV)) (TopologyByExample.RigidSpace (spKYA72MMXN4YK)) fact2JZ5UUCMZ6QT h567
  exact h566
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factWEUQC5TCIFPW : ¬(TopologyByExample.FiniteHomeomorphismGroup (spGXDCMVFTVCNV)) := by
  have h569 : ((TopologyByExample.FiniteHomeomorphismGroup (spGXDCMVFTVCNV)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (spKYA72MMXN4YK))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (spGXDCMVFTVCNV)) ↔ (TopologyByExample.FiniteHomeomorphismGroup (spKYA72MMXN4YK)))
  have h568 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spGXDCMVFTVCNV)) := propLogic65OWCPMFE6TS (TopologyByExample.FiniteHomeomorphismGroup (spGXDCMVFTVCNV)) (TopologyByExample.FiniteHomeomorphismGroup (spKYA72MMXN4YK)) factUFN2K6JJDM6O h569
  exact h568
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBA72PPQ4P24F : TopologyByExample.CountableHomeomorphismGroup (spGXDCMVFTVCNV) := by
  have h571 : ((TopologyByExample.CountableHomeomorphismGroup (spGXDCMVFTVCNV)) ↔ (TopologyByExample.CountableHomeomorphismGroup (spKYA72MMXN4YK))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (spGXDCMVFTVCNV)) ↔ (TopologyByExample.CountableHomeomorphismGroup (spKYA72MMXN4YK)))
  have h570 : TopologyByExample.CountableHomeomorphismGroup (spGXDCMVFTVCNV) := propLogicKYWSBY647C7G (TopologyByExample.CountableHomeomorphismGroup (spGXDCMVFTVCNV)) (TopologyByExample.CountableHomeomorphismGroup (spKYA72MMXN4YK)) factHK2IXTNI7RRC h571
  exact h570
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNWQWPIBJWWI3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spGXDCMVFTVCNV)) := by
  have h573 : ((TopologyByExample.AbelianHomeomorphismGroup (spGXDCMVFTVCNV)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (spKYA72MMXN4YK))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (spGXDCMVFTVCNV)) ↔ (TopologyByExample.AbelianHomeomorphismGroup (spKYA72MMXN4YK)))
  have h572 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spGXDCMVFTVCNV)) := propLogic65OWCPMFE6TS (TopologyByExample.AbelianHomeomorphismGroup (spGXDCMVFTVCNV)) (TopologyByExample.AbelianHomeomorphismGroup (spKYA72MMXN4YK)) fact3YS6O62ATBSA h573
  exact h572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMHUU3VRYESSE : TopologyByExample.TorsionHomeomorphismGroup (spGXDCMVFTVCNV) := by
  have h575 : ((TopologyByExample.TorsionHomeomorphismGroup (spGXDCMVFTVCNV)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (spKYA72MMXN4YK))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (spGXDCMVFTVCNV)) ↔ (TopologyByExample.TorsionHomeomorphismGroup (spKYA72MMXN4YK)))
  have h574 : TopologyByExample.TorsionHomeomorphismGroup (spGXDCMVFTVCNV) := propLogicKYWSBY647C7G (TopologyByExample.TorsionHomeomorphismGroup (spGXDCMVFTVCNV)) (TopologyByExample.TorsionHomeomorphismGroup (spKYA72MMXN4YK)) factSK3WTCQKJSGV h575
  exact h574
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDTRUGAXAGLEP : TopologyByExample.CompactOpenHomeoGroup (spGXDCMVFTVCNV) := by
  have h577 : ((TopologyByExample.CompactOpenHomeoGroup (spGXDCMVFTVCNV)) ↔ (TopologyByExample.CompactOpenHomeoGroup (spKYA72MMXN4YK))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (spGXDCMVFTVCNV)) ↔ (TopologyByExample.CompactOpenHomeoGroup (spKYA72MMXN4YK)))
  have h576 : TopologyByExample.CompactOpenHomeoGroup (spGXDCMVFTVCNV) := propLogicKYWSBY647C7G (TopologyByExample.CompactOpenHomeoGroup (spGXDCMVFTVCNV)) (TopologyByExample.CompactOpenHomeoGroup (spKYA72MMXN4YK)) factZKN5BOKDKZSV h577
  exact h576
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3KUBNQ2WEFJB : Countable (spGXDCMVFTVCNV) := by
  have h581 : ((Countable (spGXDCMVFTVCNV)) ↔ (Countable (spKYA72MMXN4YK))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (spGXDCMVFTVCNV)) ↔ (Countable (spKYA72MMXN4YK)))
  have h580 : Countable (spGXDCMVFTVCNV) := propLogicKYWSBY647C7G (Countable (spGXDCMVFTVCNV)) (Countable (spKYA72MMXN4YK)) factIIB4AQ7RBGO6 h581
  exact h580
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPQXJR5DJ7R5J : BaireSpace (spGXDCMVFTVCNV) := by
  have h583 : (((BaireSpace (spGXDCMVFTVCNV)))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (spGXDCMVFTVCNV))))
  have h582 : BaireSpace (spGXDCMVFTVCNV) := propLogicQ2XXCAEDUIB6 (BaireSpace (spGXDCMVFTVCNV)) h583
  exact h582
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQ3YIZ7FZDZ3G : ¬(AlexandrovDiscrete (spKYA72MMXN4YK)) := by
  have h586 : (AlexandrovDiscrete (spKYA72MMXN4YK)) → (T1Space (spKYA72MMXN4YK)) → (DiscreteTopology (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1 h2
    let : AlexandrovDiscrete (spKYA72MMXN4YK) := h1
    let : T1Space (spKYA72MMXN4YK) := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology (spKYA72MMXN4YK))
  have h585 : ¬(AlexandrovDiscrete (spKYA72MMXN4YK)) := propLogicT6Q6UI2ZKA6R (AlexandrovDiscrete (spKYA72MMXN4YK)) (DiscreteTopology (spKYA72MMXN4YK)) (T1Space (spKYA72MMXN4YK)) factJEE7MVX2YQSP factRHSTYAX2KI6Y h586
  exact h585
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6RSFPZAK725E : ¬(AlexandrovDiscrete (spGXDCMVFTVCNV)) := by
  have h587 : (((AlexandrovDiscrete (spGXDCMVFTVCNV)) → (AlexandrovDiscrete (spKYA72MMXN4YK)))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    exact («conditional_rule.closed-extension-alexandrov-reflection» (X := X) : ((AlexandrovDiscrete (spGXDCMVFTVCNV)) → (AlexandrovDiscrete (spKYA72MMXN4YK))))
  have h584 : ¬(AlexandrovDiscrete (spGXDCMVFTVCNV)) := propLogicFMFBO3QBI4TO (AlexandrovDiscrete (spGXDCMVFTVCNV)) (AlexandrovDiscrete (spKYA72MMXN4YK)) factQ3YIZ7FZDZ3G h587
  exact h584
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4Z7PN4MAX3SW : ¬(TopologyByExample.OpenOrbitsSpace (spGXDCMVFTVCNV)) := by
  have h588 : (Countable (spGXDCMVFTVCNV)) → (BaireSpace (spGXDCMVFTVCNV)) → (TopologyByExample.OpenOrbitsSpace (spGXDCMVFTVCNV)) → (AlexandrovDiscrete (spGXDCMVFTVCNV)) := by
    clear * -
    let X : Type _ := spGXDCMVFTVCNV
    intro h1 h2 h3
    let : Countable (spGXDCMVFTVCNV) := h1
    let : BaireSpace (spGXDCMVFTVCNV) := h2
    let : TopologyByExample.OpenOrbitsSpace (spGXDCMVFTVCNV) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X := X) : AlexandrovDiscrete (spGXDCMVFTVCNV))
  have h579 : ¬(TopologyByExample.OpenOrbitsSpace (spGXDCMVFTVCNV)) := propLogicIJYWD4CHIYP5 (AlexandrovDiscrete (spGXDCMVFTVCNV)) (BaireSpace (spGXDCMVFTVCNV)) (Countable (spGXDCMVFTVCNV)) (TopologyByExample.OpenOrbitsSpace (spGXDCMVFTVCNV)) fact3KUBNQ2WEFJB factPQXJR5DJ7R5J fact6RSFPZAK725E h588
  exact h579
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factE7GP7HLN7LIB : ¬(TopologyByExample.HomogeneousSpace (spGXDCMVFTVCNV)) := by
  have h589 : (TopologyByExample.HomogeneousSpace (spGXDCMVFTVCNV)) → (TopologyByExample.OpenOrbitsSpace (spGXDCMVFTVCNV)) := by
    clear * -
    let X : Type _ := spGXDCMVFTVCNV
    intro h1
    let : TopologyByExample.HomogeneousSpace (spGXDCMVFTVCNV) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (spGXDCMVFTVCNV))
  have h578 : ¬(TopologyByExample.HomogeneousSpace (spGXDCMVFTVCNV)) := propLogicHSOW4744KAQM (TopologyByExample.HomogeneousSpace (spGXDCMVFTVCNV)) (TopologyByExample.OpenOrbitsSpace (spGXDCMVFTVCNV)) fact4Z7PN4MAX3SW h589
  exact h578
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factAP5VL3EQD27J : T0Space (spGXDCMVFTVCNV) := by
  have h592 : ((T0Space (spGXDCMVFTVCNV)) ↔ (T0Space (spKYA72MMXN4YK))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (spGXDCMVFTVCNV)) ↔ (T0Space (spKYA72MMXN4YK)))
  have h591 : T0Space (spGXDCMVFTVCNV) := propLogicKYWSBY647C7G (T0Space (spGXDCMVFTVCNV)) (T0Space (spKYA72MMXN4YK)) fact7BIJCFAQEN3C h592
  exact h591
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMJO534IU6EHQ : TopologicalSpace.NoetherianSpace (spGXDCMVFTVCNV) := by
  have h595 : ((TopologicalSpace.NoetherianSpace (spGXDCMVFTVCNV)) ↔ (TopologicalSpace.NoetherianSpace (spKYA72MMXN4YK))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    exact («conditional_rule.closed-extension-noetherian» (X := X) : (TopologicalSpace.NoetherianSpace (spGXDCMVFTVCNV)) ↔ (TopologicalSpace.NoetherianSpace (spKYA72MMXN4YK)))
  have h594 : TopologicalSpace.NoetherianSpace (spGXDCMVFTVCNV) := propLogicKYWSBY647C7G (TopologicalSpace.NoetherianSpace (spGXDCMVFTVCNV)) (TopologicalSpace.NoetherianSpace (spKYA72MMXN4YK)) factDQHAAO4KT5NT h595
  exact h594
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLH43DXV3BWKE : ¬(Finite (spGXDCMVFTVCNV)) := by
  have h597 : ((Finite (spGXDCMVFTVCNV)) ↔ (Finite (spKYA72MMXN4YK))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (spGXDCMVFTVCNV)) ↔ (Finite (spKYA72MMXN4YK)))
  have h596 : ¬(Finite (spGXDCMVFTVCNV)) := propLogic65OWCPMFE6TS (Finite (spGXDCMVFTVCNV)) (Finite (spKYA72MMXN4YK)) factVOK4WW6H24IE h597
  exact h596
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBLSWFTBAUOCS : ¬(T1Space (spGXDCMVFTVCNV)) := by
  have h598 : (Countable (spGXDCMVFTVCNV)) → (T1Space (spGXDCMVFTVCNV)) → (TopologicalSpace.NoetherianSpace (spGXDCMVFTVCNV)) → (BaireSpace (spGXDCMVFTVCNV)) → (Finite (spGXDCMVFTVCNV)) := by
    clear * -
    let X : Type _ := spGXDCMVFTVCNV
    intro h1 h2 h3 h4
    let : Countable (spGXDCMVFTVCNV) := h1
    let : T1Space (spGXDCMVFTVCNV) := h2
    let : TopologicalSpace.NoetherianSpace (spGXDCMVFTVCNV) := h3
    let : BaireSpace (spGXDCMVFTVCNV) := h4
    exact («conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := X) : Finite (spGXDCMVFTVCNV))
  have h593 : ¬(T1Space (spGXDCMVFTVCNV)) := propLogicTFW7ZBK2U43U (BaireSpace (spGXDCMVFTVCNV)) (Countable (spGXDCMVFTVCNV)) (Finite (spGXDCMVFTVCNV)) (TopologicalSpace.NoetherianSpace (spGXDCMVFTVCNV)) (T1Space (spGXDCMVFTVCNV)) fact3KUBNQ2WEFJB factMJO534IU6EHQ factPQXJR5DJ7R5J factLH43DXV3BWKE h598
  exact h593
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDEAMBZCJUDWJ : ¬(TopologyByExample.BihomogeneousSpace (spGXDCMVFTVCNV)) := by
  have h599 : (T0Space (spGXDCMVFTVCNV)) → (TopologyByExample.BihomogeneousSpace (spGXDCMVFTVCNV)) → (T1Space (spGXDCMVFTVCNV)) := by
    clear * -
    let X : Type _ := spGXDCMVFTVCNV
    intro h1 h2
    let : T0Space (spGXDCMVFTVCNV) := h1
    let : TopologyByExample.BihomogeneousSpace (spGXDCMVFTVCNV) := h2
    exact («conditional_rule.t0-bihomogeneous-implies-t1» (X := X) : T1Space (spGXDCMVFTVCNV))
  have h590 : ¬(TopologyByExample.BihomogeneousSpace (spGXDCMVFTVCNV)) := propLogicNXLAYIACK4BU (TopologyByExample.BihomogeneousSpace (spGXDCMVFTVCNV)) (T0Space (spGXDCMVFTVCNV)) (T1Space (spGXDCMVFTVCNV)) factAP5VL3EQD27J factBLSWFTBAUOCS h599
  exact h590
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHSZJOLV4XPDG : TopologyByExample.TotallyPathDisconnectedSpace (spKYA72MMXN4YK) := by
  have h606 : (Countable (spKYA72MMXN4YK)) → (T1Space (spKYA72MMXN4YK)) → (TopologyByExample.TotallyPathDisconnectedSpace (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1 h2
    let : Countable (spKYA72MMXN4YK) := h1
    let : T1Space (spKYA72MMXN4YK) := h2
    exact («conditional_rule.countable-t1-implies-totally-path-disconnected» (X := X) : TopologyByExample.TotallyPathDisconnectedSpace (spKYA72MMXN4YK))
  have h605 : TopologyByExample.TotallyPathDisconnectedSpace (spKYA72MMXN4YK) := propLogicVXPYTCAQVOBL (Countable (spKYA72MMXN4YK)) (T1Space (spKYA72MMXN4YK)) (TopologyByExample.TotallyPathDisconnectedSpace (spKYA72MMXN4YK)) factIIB4AQ7RBGO6 factJEE7MVX2YQSP h606
  exact h605
private theorem fact6KFMBGQ45GFX : ¬(TopologyByExample.BiconnectedSpace (spKYA72MMXN4YK)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.FamilyMainClosures.incidence_not_biconnectedSpace))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYAD5I6TOFTO4 : ¬(Subsingleton (spKYA72MMXN4YK)) := by
  have h609 : (Subsingleton (spKYA72MMXN4YK)) → (TopologyByExample.BiconnectedSpace (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1
    let : Subsingleton (spKYA72MMXN4YK) := h1
    exact («conditional_rule.subsingleton-implies-biconnected» (X := X) : TopologyByExample.BiconnectedSpace (spKYA72MMXN4YK))
  have h607 : ¬(Subsingleton (spKYA72MMXN4YK)) := propLogicBTI3WTX5LYSO (TopologyByExample.BiconnectedSpace (spKYA72MMXN4YK)) (Subsingleton (spKYA72MMXN4YK)) fact6KFMBGQ45GFX h609
  exact h607
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJSOGYZ35EOBD : ¬(TopologyByExample.PathPreconnectedSpace (spKYA72MMXN4YK)) := by
  have h610 : (TopologyByExample.TotallyPathDisconnectedSpace (spKYA72MMXN4YK)) → (TopologyByExample.PathPreconnectedSpace (spKYA72MMXN4YK)) → (Subsingleton (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1 h2
    let : TopologyByExample.TotallyPathDisconnectedSpace (spKYA72MMXN4YK) := h1
    let : TopologyByExample.PathPreconnectedSpace (spKYA72MMXN4YK) := h2
    exact («conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := X) : Subsingleton (spKYA72MMXN4YK))
  have h604 : ¬(TopologyByExample.PathPreconnectedSpace (spKYA72MMXN4YK)) := propLogicNDFIW4KYMVYV (TopologyByExample.PathPreconnectedSpace (spKYA72MMXN4YK)) (Subsingleton (spKYA72MMXN4YK)) (TopologyByExample.TotallyPathDisconnectedSpace (spKYA72MMXN4YK)) factHSZJOLV4XPDG factYAD5I6TOFTO4 h610
  exact h604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQCENPADQ7S2D : ¬(TopologyByExample.UltraconnectedSpace (spKYA72MMXN4YK)) := by
  have h611 : (TopologyByExample.UltraconnectedSpace (spKYA72MMXN4YK)) → (TopologyByExample.PathPreconnectedSpace (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1
    let : TopologyByExample.UltraconnectedSpace (spKYA72MMXN4YK) := h1
    exact («conditional_rule.ultraconnected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace (spKYA72MMXN4YK))
  have h603 : ¬(TopologyByExample.UltraconnectedSpace (spKYA72MMXN4YK)) := propLogicBTI3WTX5LYSO (TopologyByExample.PathPreconnectedSpace (spKYA72MMXN4YK)) (TopologyByExample.UltraconnectedSpace (spKYA72MMXN4YK)) factJSOGYZ35EOBD h611
  exact h603
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNBQFOECRSKXS : ¬(TopologyByExample.UltraconnectedSpace (spGXDCMVFTVCNV)) := by
  have h612 : ((TopologyByExample.UltraconnectedSpace (spGXDCMVFTVCNV)) ↔ (TopologyByExample.UltraconnectedSpace (spKYA72MMXN4YK))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    exact («conditional_rule.closed-extension-ultraconnected» (X := X) : (TopologyByExample.UltraconnectedSpace (spGXDCMVFTVCNV)) ↔ (TopologyByExample.UltraconnectedSpace (spKYA72MMXN4YK)))
  have h602 : ¬(TopologyByExample.UltraconnectedSpace (spGXDCMVFTVCNV)) := propLogic65OWCPMFE6TS (TopologyByExample.UltraconnectedSpace (spGXDCMVFTVCNV)) (TopologyByExample.UltraconnectedSpace (spKYA72MMXN4YK)) factQCENPADQ7S2D h612
  exact h602
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factAQAEUILM54QM : ¬(IndiscreteTopology (spGXDCMVFTVCNV)) := by
  have h613 : (IndiscreteTopology (spGXDCMVFTVCNV)) → (TopologyByExample.UltraconnectedSpace (spGXDCMVFTVCNV)) := by
    clear * -
    let X : Type _ := spGXDCMVFTVCNV
    intro h1
    let : IndiscreteTopology (spGXDCMVFTVCNV) := h1
    exact («conditional_rule.indiscrete-implies-ultraconnected» (X := X) : TopologyByExample.UltraconnectedSpace (spGXDCMVFTVCNV))
  have h601 : ¬(IndiscreteTopology (spGXDCMVFTVCNV)) := propLogicHSOW4744KAQM (IndiscreteTopology (spGXDCMVFTVCNV)) (TopologyByExample.UltraconnectedSpace (spGXDCMVFTVCNV)) factNBQFOECRSKXS h613
  exact h601
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGCTUNYYKCVN5 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spGXDCMVFTVCNV)) := by
  have h614 : (TopologyByExample.StronglyTwoHomogeneousSpace (spGXDCMVFTVCNV)) → (¬(T1Space (spGXDCMVFTVCNV))) → (IndiscreteTopology (spGXDCMVFTVCNV)) := by
    clear * -
    let X : Type _ := spGXDCMVFTVCNV
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (spGXDCMVFTVCNV) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-t1-implies-indiscrete» (X := X) (h2 := h2) : IndiscreteTopology (spGXDCMVFTVCNV))
  have h600 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spGXDCMVFTVCNV)) := propLogicMOXRQAPASZVF (IndiscreteTopology (spGXDCMVFTVCNV)) (TopologyByExample.StronglyTwoHomogeneousSpace (spGXDCMVFTVCNV)) (T1Space (spGXDCMVFTVCNV)) factBLSWFTBAUOCS factAQAEUILM54QM h614
  exact h600
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3UCXEWAC6PQV : TopologyByExample.HomeomorphismFixedPointProperty (spGXDCMVFTVCNV) := by
  have h617 : (((TopologyByExample.HomeomorphismFixedPointProperty (spGXDCMVFTVCNV)))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (spGXDCMVFTVCNV))))
  have h616 : TopologyByExample.HomeomorphismFixedPointProperty (spGXDCMVFTVCNV) := propLogicQ2XXCAEDUIB6 (TopologyByExample.HomeomorphismFixedPointProperty (spGXDCMVFTVCNV)) h617
  exact h616
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact525OFJ5V27WQ : ¬(TopologyByExample.UniquelyHomogeneousSpace (spGXDCMVFTVCNV)) := by
  have h618 : (TopologyByExample.UniquelyHomogeneousSpace (spGXDCMVFTVCNV)) → (TopologyByExample.HomeomorphismFixedPointProperty (spGXDCMVFTVCNV)) → (Finite (spGXDCMVFTVCNV)) := by
    clear * -
    let X : Type _ := spGXDCMVFTVCNV
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spGXDCMVFTVCNV) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (spGXDCMVFTVCNV) := h2
    exact («conditional_rule.uniquely-homogeneous-homeomorphism-fpp-implies-finite» (X := X) : Finite (spGXDCMVFTVCNV))
  have h615 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spGXDCMVFTVCNV)) := propLogic4Y7JZ2XRXGXJ (Finite (spGXDCMVFTVCNV)) (TopologyByExample.HomeomorphismFixedPointProperty (spGXDCMVFTVCNV)) (TopologyByExample.UniquelyHomogeneousSpace (spGXDCMVFTVCNV)) fact3UCXEWAC6PQV factLH43DXV3BWKE h618
  exact h615
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2JL2WF27YCGG : TopologyByExample.FinitelyManyOrbitsSpace (spGXDCMVFTVCNV) := by
  have h620 : ((TopologyByExample.FinitelyManyOrbitsSpace (spGXDCMVFTVCNV)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (spKYA72MMXN4YK))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (spGXDCMVFTVCNV)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace (spKYA72MMXN4YK)))
  have h619 : TopologyByExample.FinitelyManyOrbitsSpace (spGXDCMVFTVCNV) := propLogicKYWSBY647C7G (TopologyByExample.FinitelyManyOrbitsSpace (spGXDCMVFTVCNV)) (TopologyByExample.FinitelyManyOrbitsSpace (spKYA72MMXN4YK)) factMWLIKE2FTVFJ h620
  exact h619
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factVKHPSQUT5KVA : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spGXDCMVFTVCNV)) := by
  have h622 : (TopologyByExample.StronglyLocallyHomogeneousSpace (spGXDCMVFTVCNV)) → (TopologyByExample.OpenOrbitsSpace (spGXDCMVFTVCNV)) := by
    clear * -
    let X : Type _ := spGXDCMVFTVCNV
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (spGXDCMVFTVCNV) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (spGXDCMVFTVCNV))
  have h621 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spGXDCMVFTVCNV)) := propLogicBTI3WTX5LYSO (TopologyByExample.OpenOrbitsSpace (spGXDCMVFTVCNV)) (TopologyByExample.StronglyLocallyHomogeneousSpace (spGXDCMVFTVCNV)) fact4Z7PN4MAX3SW h622
  exact h621
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTYS7AEV6MFZA : ¬(TopologyByExample.ScatteredSpace (spKYA72MMXN4YK)) := by
  have h627 : (TopologicalSpace.NoetherianSpace (spKYA72MMXN4YK)) → (TopologyByExample.ScatteredSpace (spKYA72MMXN4YK)) → (Finite (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (spKYA72MMXN4YK) := h1
    let : TopologyByExample.ScatteredSpace (spKYA72MMXN4YK) := h2
    exact («conditional_rule.noetherian-scattered-implies-finite» (X := X) : Finite (spKYA72MMXN4YK))
  have h626 : ¬(TopologyByExample.ScatteredSpace (spKYA72MMXN4YK)) := propLogicHXGCY2TARWSJ (Finite (spKYA72MMXN4YK)) (TopologicalSpace.NoetherianSpace (spKYA72MMXN4YK)) (TopologyByExample.ScatteredSpace (spKYA72MMXN4YK)) factDQHAAO4KT5NT factVOK4WW6H24IE h627
  exact h626
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factWFDAIGNCNTNO : ¬(TopologyByExample.ScatteredSpace (spGXDCMVFTVCNV)) := by
  have h628 : ((TopologyByExample.ScatteredSpace (spGXDCMVFTVCNV)) ↔ (TopologyByExample.ScatteredSpace (spKYA72MMXN4YK))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (spGXDCMVFTVCNV)) ↔ (TopologyByExample.ScatteredSpace (spKYA72MMXN4YK)))
  have h625 : ¬(TopologyByExample.ScatteredSpace (spGXDCMVFTVCNV)) := propLogic65OWCPMFE6TS (TopologyByExample.ScatteredSpace (spGXDCMVFTVCNV)) (TopologyByExample.ScatteredSpace (spKYA72MMXN4YK)) factTYS7AEV6MFZA h628
  exact h625
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIPUV7W5KD4UK : ¬(DiscreteTopology (spGXDCMVFTVCNV)) := by
  have h629 : (DiscreteTopology (spGXDCMVFTVCNV)) → (TopologyByExample.ScatteredSpace (spGXDCMVFTVCNV)) := by
    clear * -
    let X : Type _ := spGXDCMVFTVCNV
    intro h1
    let : DiscreteTopology (spGXDCMVFTVCNV) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (spGXDCMVFTVCNV))
  have h624 : ¬(DiscreteTopology (spGXDCMVFTVCNV)) := propLogicHSOW4744KAQM (DiscreteTopology (spGXDCMVFTVCNV)) (TopologyByExample.ScatteredSpace (spGXDCMVFTVCNV)) factWFDAIGNCNTNO h629
  exact h624
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMDIQTPTWHLCU : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spGXDCMVFTVCNV)) := by
  have h630 : (Countable (spGXDCMVFTVCNV)) → (¬(DiscreteTopology (spGXDCMVFTVCNV))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (spGXDCMVFTVCNV))) := by
    clear * -
    let X : Type _ := spGXDCMVFTVCNV
    intro h1 h2
    let : Countable (spGXDCMVFTVCNV) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spGXDCMVFTVCNV)))
  have h623 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spGXDCMVFTVCNV)) := propLogicIILMPSK7RW6E (Countable (spGXDCMVFTVCNV)) (TopologyByExample.CountableDenseHomogeneousSpace (spGXDCMVFTVCNV)) (DiscreteTopology (spGXDCMVFTVCNV)) fact3KUBNQ2WEFJB factIPUV7W5KD4UK h630
  exact h623
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factK6AATVUKASJE : CompactSpace (spGXDCMVFTVCNV) := by
  have h634 : ((CompactSpace (spGXDCMVFTVCNV)) ↔ (CompactSpace (spKYA72MMXN4YK))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (spGXDCMVFTVCNV)) ↔ (CompactSpace (spKYA72MMXN4YK)))
  have h633 : CompactSpace (spGXDCMVFTVCNV) := propLogicKYWSBY647C7G (CompactSpace (spGXDCMVFTVCNV)) (CompactSpace (spKYA72MMXN4YK)) fact6XUGRG5R2R6J h634
  exact h633
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7H3H2AL5JT66 : ¬(T2Space (spGXDCMVFTVCNV)) := by
  have h635 : (CompactSpace (spGXDCMVFTVCNV)) → (T2Space (spGXDCMVFTVCNV)) → (Countable (spGXDCMVFTVCNV)) → (TopologyByExample.ScatteredSpace (spGXDCMVFTVCNV)) := by
    clear * -
    let X : Type _ := spGXDCMVFTVCNV
    intro h1 h2 h3
    let : CompactSpace (spGXDCMVFTVCNV) := h1
    let : T2Space (spGXDCMVFTVCNV) := h2
    let : Countable (spGXDCMVFTVCNV) := h3
    exact («conditional_rule.compact-t2-countable-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (spGXDCMVFTVCNV))
  have h632 : ¬(T2Space (spGXDCMVFTVCNV)) := propLogicHCJW77YT22FH (CompactSpace (spGXDCMVFTVCNV)) (Countable (spGXDCMVFTVCNV)) (TopologyByExample.ScatteredSpace (spGXDCMVFTVCNV)) (T2Space (spGXDCMVFTVCNV)) factK6AATVUKASJE fact3KUBNQ2WEFJB factWFDAIGNCNTNO h635
  exact h632
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFBGYNMY3V33Q : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spGXDCMVFTVCNV)) := by
  have h636 : (T0Space (spGXDCMVFTVCNV)) → (TopologyByExample.AdmitsTopologicalGroupStructure (spGXDCMVFTVCNV)) → (T2Space (spGXDCMVFTVCNV)) := by
    clear * -
    let X : Type _ := spGXDCMVFTVCNV
    intro h1 h2
    let : T0Space (spGXDCMVFTVCNV) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (spGXDCMVFTVCNV) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (spGXDCMVFTVCNV))
  have h631 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spGXDCMVFTVCNV)) := propLogicNXLAYIACK4BU (TopologyByExample.AdmitsTopologicalGroupStructure (spGXDCMVFTVCNV)) (T0Space (spGXDCMVFTVCNV)) (T2Space (spGXDCMVFTVCNV)) factAP5VL3EQD27J fact7H3H2AL5JT66 h636
  exact h631
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3H7A22SLHLR7 : TopologyByExample.PathPreconnectedSpace (spGXDCMVFTVCNV) := by
  have h639 : (((TopologyByExample.PathPreconnectedSpace (spGXDCMVFTVCNV)))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (spGXDCMVFTVCNV))))
  have h638 : TopologyByExample.PathPreconnectedSpace (spGXDCMVFTVCNV) := propLogicQ2XXCAEDUIB6 (TopologyByExample.PathPreconnectedSpace (spGXDCMVFTVCNV)) h639
  exact h638
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factM5ZL3XXDV5HJ : PreconnectedSpace (spGXDCMVFTVCNV) := by
  have h640 : (TopologyByExample.PathPreconnectedSpace (spGXDCMVFTVCNV)) → (PreconnectedSpace (spGXDCMVFTVCNV)) := by
    clear * -
    let X : Type _ := spGXDCMVFTVCNV
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (spGXDCMVFTVCNV) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (spGXDCMVFTVCNV))
  have h637 : PreconnectedSpace (spGXDCMVFTVCNV) := propLogicOVQ5B3QYRHE2 (PreconnectedSpace (spGXDCMVFTVCNV)) (TopologyByExample.PathPreconnectedSpace (spGXDCMVFTVCNV)) fact3H7A22SLHLR7 h640
  exact h637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact27ADNEES34HW : ¬(TopologicalSpace.MetrizableSpace (spGXDCMVFTVCNV)) := by
  have h642 : (TopologicalSpace.MetrizableSpace (spGXDCMVFTVCNV)) → (T2Space (spGXDCMVFTVCNV)) := by
    clear * -
    let X : Type _ := spGXDCMVFTVCNV
    intro h1
    let : TopologicalSpace.MetrizableSpace (spGXDCMVFTVCNV) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (spGXDCMVFTVCNV))
  have h641 : ¬(TopologicalSpace.MetrizableSpace (spGXDCMVFTVCNV)) := propLogicHSOW4744KAQM (TopologicalSpace.MetrizableSpace (spGXDCMVFTVCNV)) (T2Space (spGXDCMVFTVCNV)) fact7H3H2AL5JT66 h642
  exact h641
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factAGWCOVXGDTDC : ¬(TopologyByExample.RigidSpace (sp6OPD5YP3LL73)) := by
  have h644 : (((TopologyByExample.RigidSpace (sp6OPD5YP3LL73)) → (TopologyByExample.RigidSpace (spD2ZWSUEA372J))) ∧ ((TopologyByExample.RigidSpace (sp6OPD5YP3LL73)) → (TopologyByExample.RigidSpace Unit))) := by
    clear * -
    let X : Type _ := spD2ZWSUEA372J
    let Y : Type _ := Unit
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp6OPD5YP3LL73)) → (TopologyByExample.RigidSpace (spD2ZWSUEA372J))) ∧ ((TopologyByExample.RigidSpace (sp6OPD5YP3LL73)) → (TopologyByExample.RigidSpace Unit)))
  have h643 : ¬(TopologyByExample.RigidSpace (sp6OPD5YP3LL73)) := propLogicNACS6WE5I6RT (TopologyByExample.RigidSpace (sp6OPD5YP3LL73)) (TopologyByExample.RigidSpace (spD2ZWSUEA372J)) (TopologyByExample.RigidSpace Unit) Shared00.factCM4Q4IFAYPON h644
  exact h643
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYYNVRXNVFJGX : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6OPD5YP3LL73)) := by
  have h646 : (((TopologyByExample.FiniteHomeomorphismGroup (sp6OPD5YP3LL73)) → (TopologyByExample.FiniteHomeomorphismGroup (spD2ZWSUEA372J))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp6OPD5YP3LL73)) → (TopologyByExample.FiniteHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := spD2ZWSUEA372J
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp6OPD5YP3LL73)) → (TopologyByExample.FiniteHomeomorphismGroup (spD2ZWSUEA372J))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp6OPD5YP3LL73)) → (TopologyByExample.FiniteHomeomorphismGroup Unit)))
  have h645 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6OPD5YP3LL73)) := propLogicNACS6WE5I6RT (TopologyByExample.FiniteHomeomorphismGroup (sp6OPD5YP3LL73)) (TopologyByExample.FiniteHomeomorphismGroup (spD2ZWSUEA372J)) (TopologyByExample.FiniteHomeomorphismGroup Unit) Shared00.factQSIABFFHMYRT h646
  exact h645
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXIDQLJFZKDG3 : TopologyByExample.CountableHomeomorphismGroup (sp6OPD5YP3LL73) := by
  have h648 : Nonempty (spD2ZWSUEA372J) := conditionIXJBNVXWCYD7
  have h649 : Nonempty Unit := condition5OMHYXXV3FMG
  have h650 : (((DiscreteTopology Unit) → (TopologyByExample.CountableHomeomorphismGroup (spD2ZWSUEA372J)) → (TopologyByExample.CountableHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (spD2ZWSUEA372J)) ∨ (TopologyByExample.CountableHomeomorphismGroup (sp6OPD5YP3LL73)))) := by
    clear * - h648 h649
    let X : Type _ := spD2ZWSUEA372J
    let Y : Type _ := Unit
    let : Nonempty (spD2ZWSUEA372J) := h648
    let : Nonempty Unit := h649
    exact («conditional_rule.sum-nd-countable-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.CountableHomeomorphismGroup (spD2ZWSUEA372J)) → (TopologyByExample.CountableHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (spD2ZWSUEA372J)) ∨ (TopologyByExample.CountableHomeomorphismGroup (sp6OPD5YP3LL73))))
  have h647 : TopologyByExample.CountableHomeomorphismGroup (sp6OPD5YP3LL73) := propLogicJGQTOUFGTFC2 (TopologyByExample.CountableHomeomorphismGroup (sp6OPD5YP3LL73)) (TopologyByExample.CountableHomeomorphismGroup (spD2ZWSUEA372J)) (TopologyByExample.CountableHomeomorphismGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (spD2ZWSUEA372J)) Shared00.fact56263QZYBQ4A Shared00.factJ3WUU2TYBAEO Shared00.factKLZ5NKU754W7 Shared00.fact6EJ4CI2KYV2Y h650
  exact h647
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factY2YEG5NCXB5C : TopologyByExample.AbelianHomeomorphismGroup (sp6OPD5YP3LL73) := by
  have h652 : Nonempty (spD2ZWSUEA372J) := conditionIXJBNVXWCYD7
  have h653 : Nonempty Unit := condition5OMHYXXV3FMG
  have h654 : (((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup (spD2ZWSUEA372J)) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (spD2ZWSUEA372J)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp6OPD5YP3LL73)))) := by
    clear * - h652 h653
    let X : Type _ := spD2ZWSUEA372J
    let Y : Type _ := Unit
    let : Nonempty (spD2ZWSUEA372J) := h652
    let : Nonempty Unit := h653
    exact («conditional_rule.sum-nd-abelian-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup (spD2ZWSUEA372J)) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (spD2ZWSUEA372J)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp6OPD5YP3LL73))))
  have h651 : TopologyByExample.AbelianHomeomorphismGroup (sp6OPD5YP3LL73) := propLogicJGQTOUFGTFC2 (TopologyByExample.AbelianHomeomorphismGroup (sp6OPD5YP3LL73)) (TopologyByExample.AbelianHomeomorphismGroup (spD2ZWSUEA372J)) (TopologyByExample.AbelianHomeomorphismGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (spD2ZWSUEA372J)) Shared00.fact56263QZYBQ4A Shared00.fact6ESMES743OH4 Shared00.fact3I7WSCRIXY7S Shared00.fact6EJ4CI2KYV2Y h654
  exact h651
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKHXU6QT3SVTW : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6OPD5YP3LL73)) := by
  have h656 : (((TopologyByExample.TorsionHomeomorphismGroup (sp6OPD5YP3LL73)) → (TopologyByExample.TorsionHomeomorphismGroup (spD2ZWSUEA372J))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp6OPD5YP3LL73)) → (TopologyByExample.TorsionHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := spD2ZWSUEA372J
    let Y : Type _ := Unit
    exact («conditional_rule.sum-torsion-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.TorsionHomeomorphismGroup (sp6OPD5YP3LL73)) → (TopologyByExample.TorsionHomeomorphismGroup (spD2ZWSUEA372J))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp6OPD5YP3LL73)) → (TopologyByExample.TorsionHomeomorphismGroup Unit)))
  have h655 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6OPD5YP3LL73)) := propLogicNACS6WE5I6RT (TopologyByExample.TorsionHomeomorphismGroup (sp6OPD5YP3LL73)) (TopologyByExample.TorsionHomeomorphismGroup (spD2ZWSUEA372J)) (TopologyByExample.TorsionHomeomorphismGroup Unit) Shared00.factRKMAGYXCFDVR h656
  exact h655
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3KJWN3CD7KJZ : ¬(TopologyByExample.CompactOpenHomeoGroup (sp6OPD5YP3LL73)) := by
  have h658 : (((TopologyByExample.CompactOpenHomeoGroup (sp6OPD5YP3LL73)) → (TopologyByExample.CompactOpenHomeoGroup (spD2ZWSUEA372J))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp6OPD5YP3LL73)) → (TopologyByExample.CompactOpenHomeoGroup Unit))) := by
    clear * -
    let X : Type _ := spD2ZWSUEA372J
    let Y : Type _ := Unit
    exact («conditional_rule.sum-compact-open-homeo-group-reflects» (X := X) (Y := Y) : ((TopologyByExample.CompactOpenHomeoGroup (sp6OPD5YP3LL73)) → (TopologyByExample.CompactOpenHomeoGroup (spD2ZWSUEA372J))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp6OPD5YP3LL73)) → (TopologyByExample.CompactOpenHomeoGroup Unit)))
  have h657 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp6OPD5YP3LL73)) := propLogicNACS6WE5I6RT (TopologyByExample.CompactOpenHomeoGroup (sp6OPD5YP3LL73)) (TopologyByExample.CompactOpenHomeoGroup (spD2ZWSUEA372J)) (TopologyByExample.CompactOpenHomeoGroup Unit) Shared00.factHHT4JDKN7YMF h658
  exact h657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNZ27RM2WSTTY : ¬(TopologyByExample.HomogeneousSpace (sp6OPD5YP3LL73)) := by
  have h660 : Nonempty (spD2ZWSUEA372J) := conditionIXJBNVXWCYD7
  have h661 : Nonempty Unit := condition5OMHYXXV3FMG
  have h662 : (((LocallyCompactSpace (spD2ZWSUEA372J)) → (TopologyByExample.HomogeneousSpace (sp6OPD5YP3LL73)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp6OPD5YP3LL73)) → (LocallyCompactSpace (spD2ZWSUEA372J))) ∧ ((TotallyDisconnectedSpace (spD2ZWSUEA372J)) → (TopologyByExample.HomogeneousSpace (sp6OPD5YP3LL73)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp6OPD5YP3LL73)) → (TotallyDisconnectedSpace (spD2ZWSUEA372J)))) := by
    clear * - h660 h661
    let X : Type _ := spD2ZWSUEA372J
    let Y : Type _ := Unit
    let : Nonempty (spD2ZWSUEA372J) := h660
    let : Nonempty Unit := h661
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace (spD2ZWSUEA372J)) → (TopologyByExample.HomogeneousSpace (sp6OPD5YP3LL73)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp6OPD5YP3LL73)) → (LocallyCompactSpace (spD2ZWSUEA372J))) ∧ ((TotallyDisconnectedSpace (spD2ZWSUEA372J)) → (TopologyByExample.HomogeneousSpace (sp6OPD5YP3LL73)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp6OPD5YP3LL73)) → (TotallyDisconnectedSpace (spD2ZWSUEA372J))))
  have h659 : ¬(TopologyByExample.HomogeneousSpace (sp6OPD5YP3LL73)) := propLogicYKPW44Q5KJOU (TopologyByExample.HomogeneousSpace (sp6OPD5YP3LL73)) (LocallyCompactSpace (spD2ZWSUEA372J)) (LocallyCompactSpace Unit) (TotallyDisconnectedSpace (spD2ZWSUEA372J)) (TotallyDisconnectedSpace Unit) Shared00.factMLBQL37PHEO2 Shared00.fact6RO6MRN2JPXT h662
  exact h659
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factHIEVZZKHXMDD : ¬(TopologyByExample.BihomogeneousSpace (sp6OPD5YP3LL73)) := by
  have h664 : (TopologyByExample.BihomogeneousSpace (sp6OPD5YP3LL73)) → (TopologyByExample.HomogeneousSpace (sp6OPD5YP3LL73)) := by
    clear * -
    let X : Type _ := sp6OPD5YP3LL73
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp6OPD5YP3LL73) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp6OPD5YP3LL73))
  have h663 : ¬(TopologyByExample.BihomogeneousSpace (sp6OPD5YP3LL73)) := propLogicHSOW4744KAQM (TopologyByExample.BihomogeneousSpace (sp6OPD5YP3LL73)) (TopologyByExample.HomogeneousSpace (sp6OPD5YP3LL73)) factNZ27RM2WSTTY h664
  exact h663
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2N4DE2BHFW6V : ¬(PreconnectedSpace (sp6OPD5YP3LL73)) := by
  have h667 : Nonempty (spD2ZWSUEA372J) := conditionIXJBNVXWCYD7
  have h668 : Nonempty Unit := condition5OMHYXXV3FMG
  have h669 : (((PreconnectedSpace (sp6OPD5YP3LL73)) → False)) := by
    clear * - h667 h668
    let X : Type _ := spD2ZWSUEA372J
    let Y : Type _ := Unit
    let : Nonempty (spD2ZWSUEA372J) := h667
    let : Nonempty Unit := h668
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp6OPD5YP3LL73)) → False))
  have h666 : ¬(PreconnectedSpace (sp6OPD5YP3LL73)) := propLogicR6E4PL2BOPDS (PreconnectedSpace (sp6OPD5YP3LL73)) h669
  exact h666
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUNPEFYKVKZP4 : ¬(TotallySeparatedSpace (sp6OPD5YP3LL73)) := by
  have h671 : ((TotallySeparatedSpace (sp6OPD5YP3LL73)) ↔ (TotallySeparatedSpace (spD2ZWSUEA372J)) ∧ (TotallySeparatedSpace Unit)) := by
    clear * -
    let X : Type _ := spD2ZWSUEA372J
    let Y : Type _ := Unit
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp6OPD5YP3LL73)) ↔ (TotallySeparatedSpace (spD2ZWSUEA372J)) ∧ (TotallySeparatedSpace Unit))
  have h670 : ¬(TotallySeparatedSpace (sp6OPD5YP3LL73)) := propLogic6X4LPGK4BAIJ (TotallySeparatedSpace (sp6OPD5YP3LL73)) (TotallySeparatedSpace (spD2ZWSUEA372J)) (TotallySeparatedSpace Unit) Shared00.factSR2W7TJFFOIA h671
  exact h670
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6X22HMQ3SFSL : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6OPD5YP3LL73)) := by
  have h672 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp6OPD5YP3LL73)) → (¬(PreconnectedSpace (sp6OPD5YP3LL73))) → (TotallySeparatedSpace (sp6OPD5YP3LL73)) := by
    clear * -
    let X : Type _ := sp6OPD5YP3LL73
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp6OPD5YP3LL73) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp6OPD5YP3LL73))
  have h665 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6OPD5YP3LL73)) := propLogicYFONIEFLNX4A (PreconnectedSpace (sp6OPD5YP3LL73)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp6OPD5YP3LL73)) (TotallySeparatedSpace (sp6OPD5YP3LL73)) fact2N4DE2BHFW6V factUNPEFYKVKZP4 h672
  exact h665
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5LJHUCXA2YEF : ¬(DiscreteTopology (sp6OPD5YP3LL73)) := by
  have h675 : ((DiscreteTopology (sp6OPD5YP3LL73)) ↔ (DiscreteTopology (spD2ZWSUEA372J)) ∧ (DiscreteTopology Unit)) := by
    clear * -
    let X : Type _ := spD2ZWSUEA372J
    let Y : Type _ := Unit
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp6OPD5YP3LL73)) ↔ (DiscreteTopology (spD2ZWSUEA372J)) ∧ (DiscreteTopology Unit))
  have h674 : ¬(DiscreteTopology (sp6OPD5YP3LL73)) := propLogic6X4LPGK4BAIJ (DiscreteTopology (sp6OPD5YP3LL73)) (DiscreteTopology (spD2ZWSUEA372J)) (DiscreteTopology Unit) Shared00.factIT5QGQEEZWQH h675
  exact h674
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factECXBOV7VGIN4 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6OPD5YP3LL73)) := by
  have h676 : (TopologyByExample.UniquelyHomogeneousSpace (sp6OPD5YP3LL73)) → (¬(PreconnectedSpace (sp6OPD5YP3LL73))) → (DiscreteTopology (sp6OPD5YP3LL73)) := by
    clear * -
    let X : Type _ := sp6OPD5YP3LL73
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp6OPD5YP3LL73) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp6OPD5YP3LL73))
  have h673 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6OPD5YP3LL73)) := propLogicLWJE4IVQAAPA (PreconnectedSpace (sp6OPD5YP3LL73)) (DiscreteTopology (sp6OPD5YP3LL73)) (TopologyByExample.UniquelyHomogeneousSpace (sp6OPD5YP3LL73)) fact2N4DE2BHFW6V fact5LJHUCXA2YEF h676
  exact h673
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJP2ZIGKWQUVK : TopologyByExample.FinitelyManyOrbitsSpace (sp6OPD5YP3LL73) := by
  have h678 : (TopologyByExample.FinitelyManyOrbitsSpace (spD2ZWSUEA372J)) → (TopologyByExample.FinitelyManyOrbitsSpace Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (sp6OPD5YP3LL73)) := by
    clear * -
    let X : Type _ := spD2ZWSUEA372J
    let Y : Type _ := Unit
    intro h1 h2
    let : TopologyByExample.FinitelyManyOrbitsSpace (spD2ZWSUEA372J) := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace Unit := h2
    exact («conditional_rule.sum-finitely-many-orbits» (X := X) (Y := Y) : TopologyByExample.FinitelyManyOrbitsSpace (sp6OPD5YP3LL73))
  have h677 : TopologyByExample.FinitelyManyOrbitsSpace (sp6OPD5YP3LL73) := propLogicNA4FZDH3CX7X (TopologyByExample.FinitelyManyOrbitsSpace (sp6OPD5YP3LL73)) (TopologyByExample.FinitelyManyOrbitsSpace (spD2ZWSUEA372J)) (TopologyByExample.FinitelyManyOrbitsSpace Unit) Shared00.factM2YDUXESEJBR Shared00.factOLGLR5ZMB4EB h678
  exact h677
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6NLCOA6NBLLA : TopologyByExample.OpenOrbitsSpace (sp6OPD5YP3LL73) := by
  have h680 : ((TopologyByExample.OpenOrbitsSpace (sp6OPD5YP3LL73)) ↔ (TopologyByExample.OpenOrbitsSpace (spD2ZWSUEA372J)) ∧ (TopologyByExample.OpenOrbitsSpace Unit)) := by
    clear * -
    let X : Type _ := spD2ZWSUEA372J
    let Y : Type _ := Unit
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp6OPD5YP3LL73)) ↔ (TopologyByExample.OpenOrbitsSpace (spD2ZWSUEA372J)) ∧ (TopologyByExample.OpenOrbitsSpace Unit))
  have h679 : TopologyByExample.OpenOrbitsSpace (sp6OPD5YP3LL73) := propLogicEZ2KJRZJYXM4 (TopologyByExample.OpenOrbitsSpace (sp6OPD5YP3LL73)) (TopologyByExample.OpenOrbitsSpace (spD2ZWSUEA372J)) (TopologyByExample.OpenOrbitsSpace Unit) Shared00.factYA2WL3K4XKAM Shared00.factIQA5ETZ4WE6D h680
  exact h679
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factV22WKKFLASKK : TopologyByExample.HomeomorphismFixedPointProperty (sp6OPD5YP3LL73) := by
  have h682 : Nonempty (spD2ZWSUEA372J) := conditionIXJBNVXWCYD7
  have h683 : Nonempty Unit := condition5OMHYXXV3FMG
  have h684 : (((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (spD2ZWSUEA372J)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp6OPD5YP3LL73)))) := by
    clear * - h682 h683
    let X : Type _ := spD2ZWSUEA372J
    let Y : Type _ := Unit
    let : Nonempty (spD2ZWSUEA372J) := h682
    let : Nonempty Unit := h683
    exact («conditional_rule.sum-nd-hfpp-right» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (spD2ZWSUEA372J)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp6OPD5YP3LL73))))
  have h681 : TopologyByExample.HomeomorphismFixedPointProperty (sp6OPD5YP3LL73) := propLogicGY2CZYN4FBJT (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (spD2ZWSUEA372J)) (TopologyByExample.HomeomorphismFixedPointProperty (sp6OPD5YP3LL73)) (TopologyByExample.HomeomorphismFixedPointProperty Unit) Shared00.fact56263QZYBQ4A Shared00.factVI2MFZXAHSYN Shared00.fact6EJ4CI2KYV2Y h684
  exact h681
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPSDOT5WOT2TB : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6OPD5YP3LL73)) := by
  have h686 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (sp6OPD5YP3LL73)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (spD2ZWSUEA372J)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit)) := by
    clear * -
    let X : Type _ := spD2ZWSUEA372J
    let Y : Type _ := Unit
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp6OPD5YP3LL73)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (spD2ZWSUEA372J)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit))
  have h685 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6OPD5YP3LL73)) := propLogic6X4LPGK4BAIJ (TopologyByExample.StronglyLocallyHomogeneousSpace (sp6OPD5YP3LL73)) (TopologyByExample.StronglyLocallyHomogeneousSpace (spD2ZWSUEA372J)) (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) Shared00.factEHFS3RAZDIXI h686
  exact h685
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26GSYPBJ2FZ4 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6OPD5YP3LL73)) := by
  have h688 : (((SecondCountableTopology (spD2ZWSUEA372J)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp6OPD5YP3LL73)) → (Countable (spD2ZWSUEA372J)) → (DiscreteTopology (spD2ZWSUEA372J))) ∧ ((SecondCountableTopology (spD2ZWSUEA372J)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp6OPD5YP3LL73)) → (Countable Unit) → (DiscreteTopology Unit))) := by
    clear * -
    let X : Type _ := spD2ZWSUEA372J
    let Y : Type _ := Unit
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology (spD2ZWSUEA372J)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp6OPD5YP3LL73)) → (Countable (spD2ZWSUEA372J)) → (DiscreteTopology (spD2ZWSUEA372J))) ∧ ((SecondCountableTopology (spD2ZWSUEA372J)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp6OPD5YP3LL73)) → (Countable Unit) → (DiscreteTopology Unit)))
  have h687 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6OPD5YP3LL73)) := propLogicFKMO4B3AQ6YO (Countable (spD2ZWSUEA372J)) (Countable Unit) (TopologyByExample.CountableDenseHomogeneousSpace (sp6OPD5YP3LL73)) (DiscreteTopology (spD2ZWSUEA372J)) (DiscreteTopology Unit) (SecondCountableTopology (spD2ZWSUEA372J)) (SecondCountableTopology Unit) Shared00.factKIN5EUIS6TMF Shared00.factOKPNDP4FG3A3 Shared00.factNCVOABNUM7JX Shared00.factIT5QGQEEZWQH h688
  exact h687
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factREH4RWAOP65W : ¬(CompletelyRegularSpace (sp6OPD5YP3LL73)) := by
  have h691 : ((CompletelyRegularSpace (sp6OPD5YP3LL73)) ↔ (CompletelyRegularSpace (spD2ZWSUEA372J)) ∧ (CompletelyRegularSpace Unit)) := by
    clear * -
    let X : Type _ := spD2ZWSUEA372J
    let Y : Type _ := Unit
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp6OPD5YP3LL73)) ↔ (CompletelyRegularSpace (spD2ZWSUEA372J)) ∧ (CompletelyRegularSpace Unit))
  have h690 : ¬(CompletelyRegularSpace (sp6OPD5YP3LL73)) := propLogic6X4LPGK4BAIJ (CompletelyRegularSpace (sp6OPD5YP3LL73)) (CompletelyRegularSpace (spD2ZWSUEA372J)) (CompletelyRegularSpace Unit) Shared00.fact63T6UYV2LZ2A h691
  exact h690
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBLJ4YGKZ4IKK : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6OPD5YP3LL73)) := by
  have h692 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp6OPD5YP3LL73)) → (CompletelyRegularSpace (sp6OPD5YP3LL73)) := by
    clear * -
    let X : Type _ := sp6OPD5YP3LL73
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp6OPD5YP3LL73) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp6OPD5YP3LL73))
  have h689 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6OPD5YP3LL73)) := propLogicHSOW4744KAQM (TopologyByExample.AdmitsTopologicalGroupStructure (sp6OPD5YP3LL73)) (CompletelyRegularSpace (sp6OPD5YP3LL73)) factREH4RWAOP65W h692
  exact h689
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7K4JFAFZ6UI7 : T1Space (sp6OPD5YP3LL73) := by
  have h694 : ((T1Space (sp6OPD5YP3LL73)) ↔ (T1Space (spD2ZWSUEA372J)) ∧ (T1Space Unit)) := by
    clear * -
    let X : Type _ := spD2ZWSUEA372J
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp6OPD5YP3LL73)) ↔ (T1Space (spD2ZWSUEA372J)) ∧ (T1Space Unit))
  have h693 : T1Space (sp6OPD5YP3LL73) := propLogicEZ2KJRZJYXM4 (T1Space (sp6OPD5YP3LL73)) (T1Space (spD2ZWSUEA372J)) (T1Space Unit) Shared00.factPYRFGZ3IZ5MH Shared00.factGXCD5IOTW6PQ h694
  exact h693
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPTYPL4PNXZQ5 : ¬(T2Space (sp6OPD5YP3LL73)) := by
  have h696 : ((T2Space (sp6OPD5YP3LL73)) ↔ (T2Space (spD2ZWSUEA372J)) ∧ (T2Space Unit)) := by
    clear * -
    let X : Type _ := spD2ZWSUEA372J
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp6OPD5YP3LL73)) ↔ (T2Space (spD2ZWSUEA372J)) ∧ (T2Space Unit))
  have h695 : ¬(T2Space (sp6OPD5YP3LL73)) := propLogic6X4LPGK4BAIJ (T2Space (sp6OPD5YP3LL73)) (T2Space (spD2ZWSUEA372J)) (T2Space Unit) Shared00.factIZW72JJMVT4V h696
  exact h695
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factRDQIOWLI6K77 : ¬(CompactSpace (sp6OPD5YP3LL73)) := by
  have h698 : ((CompactSpace (sp6OPD5YP3LL73)) ↔ (CompactSpace (spD2ZWSUEA372J)) ∧ (CompactSpace Unit)) := by
    clear * -
    let X : Type _ := spD2ZWSUEA372J
    let Y : Type _ := Unit
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp6OPD5YP3LL73)) ↔ (CompactSpace (spD2ZWSUEA372J)) ∧ (CompactSpace Unit))
  have h697 : ¬(CompactSpace (sp6OPD5YP3LL73)) := propLogic6X4LPGK4BAIJ (CompactSpace (sp6OPD5YP3LL73)) (CompactSpace (spD2ZWSUEA372J)) (CompactSpace Unit) Shared00.factZXMNPP5GK5O7 h698
  exact h697
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBQ4QY7SSXL4Q : ¬(TopologicalSpace.MetrizableSpace (sp6OPD5YP3LL73)) := by
  have h700 : ((TopologicalSpace.MetrizableSpace (sp6OPD5YP3LL73)) ↔ (TopologicalSpace.MetrizableSpace (spD2ZWSUEA372J)) ∧ (TopologicalSpace.MetrizableSpace Unit)) := by
    clear * -
    let X : Type _ := spD2ZWSUEA372J
    let Y : Type _ := Unit
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp6OPD5YP3LL73)) ↔ (TopologicalSpace.MetrizableSpace (spD2ZWSUEA372J)) ∧ (TopologicalSpace.MetrizableSpace Unit))
  have h699 : ¬(TopologicalSpace.MetrizableSpace (sp6OPD5YP3LL73)) := propLogic6X4LPGK4BAIJ (TopologicalSpace.MetrizableSpace (sp6OPD5YP3LL73)) (TopologicalSpace.MetrizableSpace (spD2ZWSUEA372J)) (TopologicalSpace.MetrizableSpace Unit) Shared00.factEJJFYRDH7R24 h700
  exact h699
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUXEBU4CD4QJY : ¬(Finite (sp6OPD5YP3LL73)) := by
  have h702 : ((Finite (sp6OPD5YP3LL73)) ↔ (Finite (spD2ZWSUEA372J)) ∧ (Finite Unit)) := by
    clear * -
    let X : Type _ := spD2ZWSUEA372J
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp6OPD5YP3LL73)) ↔ (Finite (spD2ZWSUEA372J)) ∧ (Finite Unit))
  have h701 : ¬(Finite (sp6OPD5YP3LL73)) := propLogic6X4LPGK4BAIJ (Finite (sp6OPD5YP3LL73)) (Finite (spD2ZWSUEA372J)) (Finite Unit) Shared00.factZNN4J424RMYD h702
  exact h701
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4OEPIVVI6WDY : T0Space (sp6OPD5YP3LL73) := by
  have h704 : ((T0Space (sp6OPD5YP3LL73)) ↔ (T0Space (spD2ZWSUEA372J)) ∧ (T0Space Unit)) := by
    clear * -
    let X : Type _ := spD2ZWSUEA372J
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp6OPD5YP3LL73)) ↔ (T0Space (spD2ZWSUEA372J)) ∧ (T0Space Unit))
  have h703 : T0Space (sp6OPD5YP3LL73) := propLogicEZ2KJRZJYXM4 (T0Space (sp6OPD5YP3LL73)) (T0Space (spD2ZWSUEA372J)) (T0Space Unit) Shared00.fact2DVPFTSIWXY7 Shared00.fact4D5NKS2MQEVE h704
  exact h703
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCEOLL5VMVWTA : ¬(TopologyByExample.RigidSpace (spJOBVIKBRURLX)) := by
  have h706 : (((TopologyByExample.RigidSpace (spJOBVIKBRURLX)) → (TopologyByExample.RigidSpace (spKYA72MMXN4YK))) ∧ ((TopologyByExample.RigidSpace (spJOBVIKBRURLX)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (spJOBVIKBRURLX)) → (TopologyByExample.RigidSpace (spKYA72MMXN4YK))) ∧ ((TopologyByExample.RigidSpace (spJOBVIKBRURLX)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
  have h705 : ¬(TopologyByExample.RigidSpace (spJOBVIKBRURLX)) := propLogicJTINVRQPEKBV (TopologyByExample.RigidSpace (spJOBVIKBRURLX)) (TopologyByExample.RigidSpace (spKYA72MMXN4YK)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) Shared00.factUNL7SH7CXXZM h706
  exact h705
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factD5J4RX2B2IM3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spJOBVIKBRURLX)) := by
  have h708 : (((TopologyByExample.FiniteHomeomorphismGroup (spJOBVIKBRURLX)) → (TopologyByExample.FiniteHomeomorphismGroup (spKYA72MMXN4YK))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (spJOBVIKBRURLX)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (spJOBVIKBRURLX)) → (TopologyByExample.FiniteHomeomorphismGroup (spKYA72MMXN4YK))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (spJOBVIKBRURLX)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
  have h707 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spJOBVIKBRURLX)) := propLogicJTINVRQPEKBV (TopologyByExample.FiniteHomeomorphismGroup (spJOBVIKBRURLX)) (TopologyByExample.FiniteHomeomorphismGroup (spKYA72MMXN4YK)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) Shared00.factJWEYFAX4M4VB h708
  exact h707
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3IOGH67NEENG : ¬(TopologyByExample.CountableHomeomorphismGroup (spJOBVIKBRURLX)) := by
  have h710 : (((TopologyByExample.CountableHomeomorphismGroup (spJOBVIKBRURLX)) → (TopologyByExample.CountableHomeomorphismGroup (spKYA72MMXN4YK))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (spJOBVIKBRURLX)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (spJOBVIKBRURLX)) → (TopologyByExample.CountableHomeomorphismGroup (spKYA72MMXN4YK))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (spJOBVIKBRURLX)) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
  have h709 : ¬(TopologyByExample.CountableHomeomorphismGroup (spJOBVIKBRURLX)) := propLogicJTINVRQPEKBV (TopologyByExample.CountableHomeomorphismGroup (spJOBVIKBRURLX)) (TopologyByExample.CountableHomeomorphismGroup (spKYA72MMXN4YK)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) Shared00.factLLJUB7C64K6Q h710
  exact h709
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMEZ6T4FO7MGP : ¬(TopologyByExample.AbelianHomeomorphismGroup (spJOBVIKBRURLX)) := by
  have h712 : (((TopologyByExample.AbelianHomeomorphismGroup (spJOBVIKBRURLX)) → (TopologyByExample.AbelianHomeomorphismGroup (spKYA72MMXN4YK))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (spJOBVIKBRURLX)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-abelian-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.AbelianHomeomorphismGroup (spJOBVIKBRURLX)) → (TopologyByExample.AbelianHomeomorphismGroup (spKYA72MMXN4YK))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (spJOBVIKBRURLX)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
  have h711 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spJOBVIKBRURLX)) := propLogicNACS6WE5I6RT (TopologyByExample.AbelianHomeomorphismGroup (spJOBVIKBRURLX)) (TopologyByExample.AbelianHomeomorphismGroup (spKYA72MMXN4YK)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) fact3YS6O62ATBSA h712
  exact h711
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIRXUNH5O6RBX : TopologyByExample.TorsionHomeomorphismGroup (spJOBVIKBRURLX) := by
  have h714 : (((PreconnectedSpace (spKYA72MMXN4YK)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) → (TopologyByExample.TorsionHomeomorphismGroup (spKYA72MMXN4YK)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) → (TopologyByExample.AbelianHomeomorphismGroup (spKYA72MMXN4YK)) ∨ (TopologyByExample.TorsionHomeomorphismGroup (spJOBVIKBRURLX)))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-abelian-summand-torsion-homeo» (X := X) (Y := Y) : ((PreconnectedSpace (spKYA72MMXN4YK)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) → (TopologyByExample.TorsionHomeomorphismGroup (spKYA72MMXN4YK)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) → (TopologyByExample.AbelianHomeomorphismGroup (spKYA72MMXN4YK)) ∨ (TopologyByExample.TorsionHomeomorphismGroup (spJOBVIKBRURLX))))
  have h713 : TopologyByExample.TorsionHomeomorphismGroup (spJOBVIKBRURLX) := propLogic6X3J7RIQC25A (TopologyByExample.AbelianHomeomorphismGroup (spKYA72MMXN4YK)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) (PreconnectedSpace (spKYA72MMXN4YK)) (TopologyByExample.TorsionHomeomorphismGroup (spJOBVIKBRURLX)) (TopologyByExample.TorsionHomeomorphismGroup (spKYA72MMXN4YK)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) factGXXVPBJFPMQL Shared00.factBSS7UQKQBHIL factSK3WTCQKJSGV Shared00.factMGJ33CSVCMOX fact3YS6O62ATBSA h714
  exact h713
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZT4YRSKGCOMB : TopologyByExample.CompactOpenHomeoGroup (spJOBVIKBRURLX) := by
  have h716 : (((PreconnectedSpace (spKYA72MMXN4YK)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) → (TopologyByExample.CompactOpenHomeoGroup (spKYA72MMXN4YK)) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) → (TopologyByExample.AbelianHomeomorphismGroup (spKYA72MMXN4YK)) ∨ (TopologyByExample.CompactOpenHomeoGroup (spJOBVIKBRURLX)))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-abelian-summand-compact-open» (X := X) (Y := Y) : ((PreconnectedSpace (spKYA72MMXN4YK)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) → (TopologyByExample.CompactOpenHomeoGroup (spKYA72MMXN4YK)) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) → (TopologyByExample.AbelianHomeomorphismGroup (spKYA72MMXN4YK)) ∨ (TopologyByExample.CompactOpenHomeoGroup (spJOBVIKBRURLX))))
  have h715 : TopologyByExample.CompactOpenHomeoGroup (spJOBVIKBRURLX) := propLogicTWK3FB4CZPDA (TopologyByExample.AbelianHomeomorphismGroup (spKYA72MMXN4YK)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) (TopologyByExample.CompactOpenHomeoGroup (spJOBVIKBRURLX)) (TopologyByExample.CompactOpenHomeoGroup (spKYA72MMXN4YK)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) (PreconnectedSpace (spKYA72MMXN4YK)) factGXXVPBJFPMQL Shared00.factBSS7UQKQBHIL factZKN5BOKDKZSV Shared00.factH3YDGOKDUN5R fact3YS6O62ATBSA h716
  exact h715
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMTJ2IKFRNWGM : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spJOBVIKBRURLX)) := by
  have h719 : (((PreconnectedSpace (spKYA72MMXN4YK)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) → (TopologyByExample.FinitelyManyOrbitsSpace (spJOBVIKBRURLX)) → (TopologyByExample.AbelianHomeomorphismGroup (spKYA72MMXN4YK)) ∨ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-abelian-summand-finitely-many-orbits-right» (X := X) (Y := Y) : ((PreconnectedSpace (spKYA72MMXN4YK)) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) → (TopologyByExample.FinitelyManyOrbitsSpace (spJOBVIKBRURLX)) → (TopologyByExample.AbelianHomeomorphismGroup (spKYA72MMXN4YK)) ∨ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
  have h718 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spJOBVIKBRURLX)) := propLogic672ELI36XUNP (TopologyByExample.AbelianHomeomorphismGroup (spKYA72MMXN4YK)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) (PreconnectedSpace (spKYA72MMXN4YK)) (TopologyByExample.FinitelyManyOrbitsSpace (spJOBVIKBRURLX)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) factGXXVPBJFPMQL Shared00.factBSS7UQKQBHIL fact3YS6O62ATBSA Shared00.factANZ7ISNLWEWF h719
  exact h718
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4O442CMWWHSL : ¬(TopologyByExample.HomogeneousSpace (spJOBVIKBRURLX)) := by
  have h720 : (TopologyByExample.HomogeneousSpace (spJOBVIKBRURLX)) → (TopologyByExample.FinitelyManyOrbitsSpace (spJOBVIKBRURLX)) := by
    clear * -
    let X : Type _ := spJOBVIKBRURLX
    intro h1
    let : TopologyByExample.HomogeneousSpace (spJOBVIKBRURLX) := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (spJOBVIKBRURLX))
  have h717 : ¬(TopologyByExample.HomogeneousSpace (spJOBVIKBRURLX)) := propLogicBTI3WTX5LYSO (TopologyByExample.FinitelyManyOrbitsSpace (spJOBVIKBRURLX)) (TopologyByExample.HomogeneousSpace (spJOBVIKBRURLX)) factMTJ2IKFRNWGM h720
  exact h717
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factVPDGLE64YOWH : ¬(TopologyByExample.BihomogeneousSpace (spJOBVIKBRURLX)) := by
  have h722 : (TopologyByExample.BihomogeneousSpace (spJOBVIKBRURLX)) → (TopologyByExample.HomogeneousSpace (spJOBVIKBRURLX)) := by
    clear * -
    let X : Type _ := spJOBVIKBRURLX
    intro h1
    let : TopologyByExample.BihomogeneousSpace (spJOBVIKBRURLX) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (spJOBVIKBRURLX))
  have h721 : ¬(TopologyByExample.BihomogeneousSpace (spJOBVIKBRURLX)) := propLogicHSOW4744KAQM (TopologyByExample.BihomogeneousSpace (spJOBVIKBRURLX)) (TopologyByExample.HomogeneousSpace (spJOBVIKBRURLX)) fact4O442CMWWHSL h722
  exact h721
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factF454JEMJ465N : ExtremallyDisconnected (spKYA72MMXN4YK) := by
  have h727 : (PreirreducibleSpace (spKYA72MMXN4YK)) → (ExtremallyDisconnected (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1
    let : PreirreducibleSpace (spKYA72MMXN4YK) := h1
    exact («conditional_rule.hyperconnected-implies-extremally-disconnected» (X := X) : ExtremallyDisconnected (spKYA72MMXN4YK))
  have h726 : ExtremallyDisconnected (spKYA72MMXN4YK) := propLogicOVQ5B3QYRHE2 (ExtremallyDisconnected (spKYA72MMXN4YK)) (PreirreducibleSpace (spKYA72MMXN4YK)) factB7FJ26B5GT35 h727
  exact h726
private theorem factOOG7GGWE6PPD : ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := TopologyByExample.Spaces.Incidence.Periodic.ed TopologyByExample.Spaces.Incidence.Periodic.spectrum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact47YE6U2ULT7G : ExtremallyDisconnected (spJOBVIKBRURLX) := by
  have h728 : ((ExtremallyDisconnected (spJOBVIKBRURLX)) ↔ (ExtremallyDisconnected (spKYA72MMXN4YK)) ∧ (ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-extremally-disconnected» (X := X) (Y := Y) : (ExtremallyDisconnected (spJOBVIKBRURLX)) ↔ (ExtremallyDisconnected (spKYA72MMXN4YK)) ∧ (ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h725 : ExtremallyDisconnected (spJOBVIKBRURLX) := propLogicEZ2KJRZJYXM4 (ExtremallyDisconnected (spJOBVIKBRURLX)) (ExtremallyDisconnected (spKYA72MMXN4YK)) (ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) factF454JEMJ465N factOOG7GGWE6PPD h728
  exact h725
private theorem factQ32W6W4FJAHF : ParacompactSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := TopologyByExample.Spaces.Incidence.Periodic.para TopologyByExample.Spaces.Incidence.Periodic.spectrum
private theorem fact6XFLKKYGHJT7 : ¬(PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogic7P4VMALEVM6E _ _ _ factQ32W6W4FJAHF Shared00.factAF37O2K4XGOZ (fun _ _ ↦ «conditional_rule.paracompact-hyperconnected-implies-compact» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFFBPXHPTVSCL : ¬(PreirreducibleSpace (spJOBVIKBRURLX)) := by
  have h732 : (((PreirreducibleSpace (spJOBVIKBRURLX)) → (PreirreducibleSpace (spKYA72MMXN4YK))) ∧ ((PreirreducibleSpace (spJOBVIKBRURLX)) → (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-hyperconnected-summands» (X := X) (Y := Y) : ((PreirreducibleSpace (spJOBVIKBRURLX)) → (PreirreducibleSpace (spKYA72MMXN4YK))) ∧ ((PreirreducibleSpace (spJOBVIKBRURLX)) → (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
  have h729 : ¬(PreirreducibleSpace (spJOBVIKBRURLX)) := propLogicJTINVRQPEKBV (PreirreducibleSpace (spJOBVIKBRURLX)) (PreirreducibleSpace (spKYA72MMXN4YK)) (PreirreducibleSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) fact6XFLKKYGHJT7 h732
  exact h729
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDEIWB4VVMOFW : ¬(PreconnectedSpace (spJOBVIKBRURLX)) := by
  have h733 : (ExtremallyDisconnected (spJOBVIKBRURLX)) → (PreconnectedSpace (spJOBVIKBRURLX)) → (PreirreducibleSpace (spJOBVIKBRURLX)) := by
    clear * -
    let X : Type _ := spJOBVIKBRURLX
    intro h1 h2
    let : ExtremallyDisconnected (spJOBVIKBRURLX) := h1
    let : PreconnectedSpace (spJOBVIKBRURLX) := h2
    exact («conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X := X) : PreirreducibleSpace (spJOBVIKBRURLX))
  have h724 : ¬(PreconnectedSpace (spJOBVIKBRURLX)) := propLogicNXLAYIACK4BU (PreconnectedSpace (spJOBVIKBRURLX)) (ExtremallyDisconnected (spJOBVIKBRURLX)) (PreirreducibleSpace (spJOBVIKBRURLX)) fact47YE6U2ULT7G factFFBPXHPTVSCL h733
  exact h724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factASRQP4VKSMRA : ¬(TotallySeparatedSpace (spJOBVIKBRURLX)) := by
  have h735 : ((TotallySeparatedSpace (spJOBVIKBRURLX)) ↔ (TotallySeparatedSpace (spKYA72MMXN4YK)) ∧ (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (spJOBVIKBRURLX)) ↔ (TotallySeparatedSpace (spKYA72MMXN4YK)) ∧ (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h734 : ¬(TotallySeparatedSpace (spJOBVIKBRURLX)) := propLogicFV2LFWBCLOWO (TotallySeparatedSpace (spJOBVIKBRURLX)) (TotallySeparatedSpace (spKYA72MMXN4YK)) (TotallySeparatedSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) Shared00.factSGSWLF2DLM72 h735
  exact h734
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factRHZAQZ2VX23L : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spJOBVIKBRURLX)) := by
  have h736 : (TopologyByExample.StronglyTwoHomogeneousSpace (spJOBVIKBRURLX)) → (¬(PreconnectedSpace (spJOBVIKBRURLX))) → (TotallySeparatedSpace (spJOBVIKBRURLX)) := by
    clear * -
    let X : Type _ := spJOBVIKBRURLX
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (spJOBVIKBRURLX) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (spJOBVIKBRURLX))
  have h723 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spJOBVIKBRURLX)) := propLogicYFONIEFLNX4A (PreconnectedSpace (spJOBVIKBRURLX)) (TopologyByExample.StronglyTwoHomogeneousSpace (spJOBVIKBRURLX)) (TotallySeparatedSpace (spJOBVIKBRURLX)) factDEIWB4VVMOFW factASRQP4VKSMRA h736
  exact h723
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYDOWMVDM56ZD : ¬(DiscreteTopology (spJOBVIKBRURLX)) := by
  have h739 : ((DiscreteTopology (spJOBVIKBRURLX)) ↔ (DiscreteTopology (spKYA72MMXN4YK)) ∧ (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (spJOBVIKBRURLX)) ↔ (DiscreteTopology (spKYA72MMXN4YK)) ∧ (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h738 : ¬(DiscreteTopology (spJOBVIKBRURLX)) := propLogicFV2LFWBCLOWO (DiscreteTopology (spJOBVIKBRURLX)) (DiscreteTopology (spKYA72MMXN4YK)) (DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) Shared00.fact53S7DRD7JJKK h739
  exact h738
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTYK4SQYMSPX6 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spJOBVIKBRURLX)) := by
  have h740 : (TopologyByExample.UniquelyHomogeneousSpace (spJOBVIKBRURLX)) → (¬(PreconnectedSpace (spJOBVIKBRURLX))) → (DiscreteTopology (spJOBVIKBRURLX)) := by
    clear * -
    let X : Type _ := spJOBVIKBRURLX
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spJOBVIKBRURLX) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (spJOBVIKBRURLX))
  have h737 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spJOBVIKBRURLX)) := propLogicLWJE4IVQAAPA (PreconnectedSpace (spJOBVIKBRURLX)) (DiscreteTopology (spJOBVIKBRURLX)) (TopologyByExample.UniquelyHomogeneousSpace (spJOBVIKBRURLX)) factDEIWB4VVMOFW factYDOWMVDM56ZD h740
  exact h737
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSEUOM5VCUARF : TopologyByExample.OpenOrbitsSpace (spJOBVIKBRURLX) := by
  have h742 : ((TopologyByExample.OpenOrbitsSpace (spJOBVIKBRURLX)) ↔ (TopologyByExample.OpenOrbitsSpace (spKYA72MMXN4YK)) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (spJOBVIKBRURLX)) ↔ (TopologyByExample.OpenOrbitsSpace (spKYA72MMXN4YK)) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h741 : TopologyByExample.OpenOrbitsSpace (spJOBVIKBRURLX) := propLogicEZ2KJRZJYXM4 (TopologyByExample.OpenOrbitsSpace (spJOBVIKBRURLX)) (TopologyByExample.OpenOrbitsSpace (spKYA72MMXN4YK)) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) fact6QJ4D6LP3WFU Shared00.fact3XJRNCB7X3CL h742
  exact h741
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSYRFTPU5DBGM : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spJOBVIKBRURLX)) := by
  have h744 : (((TopologyByExample.HomeomorphismFixedPointProperty (spJOBVIKBRURLX)) → (TopologyByExample.HomeomorphismFixedPointProperty (spKYA72MMXN4YK)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-hfpp-reflects» (X := X) (Y := Y) : ((TopologyByExample.HomeomorphismFixedPointProperty (spJOBVIKBRURLX)) → (TopologyByExample.HomeomorphismFixedPointProperty (spKYA72MMXN4YK)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
  have h743 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spJOBVIKBRURLX)) := propLogic6XSIBGJM5SVG (TopologyByExample.HomeomorphismFixedPointProperty (spJOBVIKBRURLX)) (TopologyByExample.HomeomorphismFixedPointProperty (spKYA72MMXN4YK)) (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) factSMILUN5Y6DTD Shared00.factX7BCVK6VND5K h744
  exact h743
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6SUG3MLYACR4 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spJOBVIKBRURLX)) := by
  have h746 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (spJOBVIKBRURLX)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (spKYA72MMXN4YK)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (spJOBVIKBRURLX)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (spKYA72MMXN4YK)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h745 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spJOBVIKBRURLX)) := propLogicFV2LFWBCLOWO (TopologyByExample.StronglyLocallyHomogeneousSpace (spJOBVIKBRURLX)) (TopologyByExample.StronglyLocallyHomogeneousSpace (spKYA72MMXN4YK)) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) Shared00.factKC6GB75ND7X6 h746
  exact h745
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factX7JFZFEC7VYN : ¬(TopologicalSpace.SeparableSpace (spJOBVIKBRURLX)) := by
  have h749 : ((TopologicalSpace.SeparableSpace (spJOBVIKBRURLX)) ↔ (TopologicalSpace.SeparableSpace (spKYA72MMXN4YK)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-separable» (X := X) (Y := Y) : (TopologicalSpace.SeparableSpace (spJOBVIKBRURLX)) ↔ (TopologicalSpace.SeparableSpace (spKYA72MMXN4YK)) ∧ (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h748 : ¬(TopologicalSpace.SeparableSpace (spJOBVIKBRURLX)) := propLogicFV2LFWBCLOWO (TopologicalSpace.SeparableSpace (spJOBVIKBRURLX)) (TopologicalSpace.SeparableSpace (spKYA72MMXN4YK)) (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) Shared00.fact3QYG2VNCWAFR h749
  exact h748
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7KAVGIRAW42F : TopologyByExample.CountableDenseHomogeneousSpace (spJOBVIKBRURLX) := by
  have h750 : (¬(TopologicalSpace.SeparableSpace (spJOBVIKBRURLX))) → (TopologyByExample.CountableDenseHomogeneousSpace (spJOBVIKBRURLX)) := by
    clear * -
    let X : Type _ := spJOBVIKBRURLX
    intro h1
    exact («conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := X) (h1 := h1) : TopologyByExample.CountableDenseHomogeneousSpace (spJOBVIKBRURLX))
  have h747 : TopologyByExample.CountableDenseHomogeneousSpace (spJOBVIKBRURLX) := propLogicCMPIRBUYC3IY (TopologyByExample.CountableDenseHomogeneousSpace (spJOBVIKBRURLX)) (TopologicalSpace.SeparableSpace (spJOBVIKBRURLX)) factX7JFZFEC7VYN h750
  exact h747
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7XLPR7LWXYFQ : ¬(CompletelyRegularSpace (spJOBVIKBRURLX)) := by
  have h753 : ((CompletelyRegularSpace (spJOBVIKBRURLX)) ↔ (CompletelyRegularSpace (spKYA72MMXN4YK)) ∧ (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (spJOBVIKBRURLX)) ↔ (CompletelyRegularSpace (spKYA72MMXN4YK)) ∧ (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h752 : ¬(CompletelyRegularSpace (spJOBVIKBRURLX)) := propLogicFV2LFWBCLOWO (CompletelyRegularSpace (spJOBVIKBRURLX)) (CompletelyRegularSpace (spKYA72MMXN4YK)) (CompletelyRegularSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) Shared00.factSMWKNVVGEVJL h753
  exact h752
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factXRZQF2ABFLEQ : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spJOBVIKBRURLX)) := by
  have h754 : (TopologyByExample.AdmitsTopologicalGroupStructure (spJOBVIKBRURLX)) → (CompletelyRegularSpace (spJOBVIKBRURLX)) := by
    clear * -
    let X : Type _ := spJOBVIKBRURLX
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (spJOBVIKBRURLX) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (spJOBVIKBRURLX))
  have h751 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spJOBVIKBRURLX)) := propLogicHSOW4744KAQM (TopologyByExample.AdmitsTopologicalGroupStructure (spJOBVIKBRURLX)) (CompletelyRegularSpace (spJOBVIKBRURLX)) fact7XLPR7LWXYFQ h754
  exact h751
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTSCHGFTRWKPM : T1Space (spJOBVIKBRURLX) := by
  have h756 : ((T1Space (spJOBVIKBRURLX)) ↔ (T1Space (spKYA72MMXN4YK)) ∧ (T1Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (spJOBVIKBRURLX)) ↔ (T1Space (spKYA72MMXN4YK)) ∧ (T1Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h755 : T1Space (spJOBVIKBRURLX) := propLogicEZ2KJRZJYXM4 (T1Space (spJOBVIKBRURLX)) (T1Space (spKYA72MMXN4YK)) (T1Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) factJEE7MVX2YQSP Shared00.fact3AL74IFUBIJZ h756
  exact h755
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKCXPO45HUJQN : ¬(T2Space (spJOBVIKBRURLX)) := by
  have h758 : ((T2Space (spJOBVIKBRURLX)) ↔ (T2Space (spKYA72MMXN4YK)) ∧ (T2Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (spJOBVIKBRURLX)) ↔ (T2Space (spKYA72MMXN4YK)) ∧ (T2Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h757 : ¬(T2Space (spJOBVIKBRURLX)) := propLogicFV2LFWBCLOWO (T2Space (spJOBVIKBRURLX)) (T2Space (spKYA72MMXN4YK)) (T2Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) Shared00.factBMILTHRFSD2M h758
  exact h757
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factRJ46N63ROAW4 : ¬(CompactSpace (spJOBVIKBRURLX)) := by
  have h760 : ((CompactSpace (spJOBVIKBRURLX)) ↔ (CompactSpace (spKYA72MMXN4YK)) ∧ (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (spJOBVIKBRURLX)) ↔ (CompactSpace (spKYA72MMXN4YK)) ∧ (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h759 : ¬(CompactSpace (spJOBVIKBRURLX)) := propLogicFV2LFWBCLOWO (CompactSpace (spJOBVIKBRURLX)) (CompactSpace (spKYA72MMXN4YK)) (CompactSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) Shared00.factAF37O2K4XGOZ h760
  exact h759
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factPQ5MGWJD7CGR : ¬(TopologicalSpace.MetrizableSpace (spJOBVIKBRURLX)) := by
  have h762 : ((TopologicalSpace.MetrizableSpace (spJOBVIKBRURLX)) ↔ (TopologicalSpace.MetrizableSpace (spKYA72MMXN4YK)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (spJOBVIKBRURLX)) ↔ (TopologicalSpace.MetrizableSpace (spKYA72MMXN4YK)) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h761 : ¬(TopologicalSpace.MetrizableSpace (spJOBVIKBRURLX)) := propLogicFV2LFWBCLOWO (TopologicalSpace.MetrizableSpace (spJOBVIKBRURLX)) (TopologicalSpace.MetrizableSpace (spKYA72MMXN4YK)) (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) Shared00.factIXWGUYETY36T h762
  exact h761
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBFGRPMXMEAFK : ¬(Finite (spJOBVIKBRURLX)) := by
  have h764 : ((Finite (spJOBVIKBRURLX)) ↔ (Finite (spKYA72MMXN4YK)) ∧ (Finite TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (spJOBVIKBRURLX)) ↔ (Finite (spKYA72MMXN4YK)) ∧ (Finite TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h763 : ¬(Finite (spJOBVIKBRURLX)) := propLogicFV2LFWBCLOWO (Finite (spJOBVIKBRURLX)) (Finite (spKYA72MMXN4YK)) (Finite TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) Shared00.factMIOXP7UWLJMI h764
  exact h763
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCUI6HJFKNL7O : T0Space (spJOBVIKBRURLX) := by
  have h766 : ((T0Space (spJOBVIKBRURLX)) ↔ (T0Space (spKYA72MMXN4YK)) ∧ (T0Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (spJOBVIKBRURLX)) ↔ (T0Space (spKYA72MMXN4YK)) ∧ (T0Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h765 : T0Space (spJOBVIKBRURLX) := propLogicEZ2KJRZJYXM4 (T0Space (spJOBVIKBRURLX)) (T0Space (spKYA72MMXN4YK)) (T0Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) fact7BIJCFAQEN3C Shared00.fact4HZT25GQMDCV h766
  exact h765
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSCUMCZVO3THE : ¬(TopologyByExample.RigidSpace (spN3X2ESB7L6PT)) := by
  have h768 : (((TopologyByExample.RigidSpace (spN3X2ESB7L6PT)) → (TopologyByExample.RigidSpace (spJOBVIKBRURLX))) ∧ ((TopologyByExample.RigidSpace (spN3X2ESB7L6PT)) → (TopologyByExample.RigidSpace Unit))) := by
    clear * -
    let X : Type _ := spJOBVIKBRURLX
    let Y : Type _ := Unit
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (spN3X2ESB7L6PT)) → (TopologyByExample.RigidSpace (spJOBVIKBRURLX))) ∧ ((TopologyByExample.RigidSpace (spN3X2ESB7L6PT)) → (TopologyByExample.RigidSpace Unit)))
  have h767 : ¬(TopologyByExample.RigidSpace (spN3X2ESB7L6PT)) := propLogicNACS6WE5I6RT (TopologyByExample.RigidSpace (spN3X2ESB7L6PT)) (TopologyByExample.RigidSpace (spJOBVIKBRURLX)) (TopologyByExample.RigidSpace Unit) factCEOLL5VMVWTA h768
  exact h767
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDDBMBSYSPGGH : ¬(TopologyByExample.FiniteHomeomorphismGroup (spN3X2ESB7L6PT)) := by
  have h770 : (((TopologyByExample.FiniteHomeomorphismGroup (spN3X2ESB7L6PT)) → (TopologyByExample.FiniteHomeomorphismGroup (spJOBVIKBRURLX))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (spN3X2ESB7L6PT)) → (TopologyByExample.FiniteHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := spJOBVIKBRURLX
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (spN3X2ESB7L6PT)) → (TopologyByExample.FiniteHomeomorphismGroup (spJOBVIKBRURLX))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (spN3X2ESB7L6PT)) → (TopologyByExample.FiniteHomeomorphismGroup Unit)))
  have h769 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spN3X2ESB7L6PT)) := propLogicNACS6WE5I6RT (TopologyByExample.FiniteHomeomorphismGroup (spN3X2ESB7L6PT)) (TopologyByExample.FiniteHomeomorphismGroup (spJOBVIKBRURLX)) (TopologyByExample.FiniteHomeomorphismGroup Unit) factD5J4RX2B2IM3 h770
  exact h769
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factRMAG2FA6QXRM : ¬(TopologyByExample.CountableHomeomorphismGroup (spN3X2ESB7L6PT)) := by
  have h772 : (((TopologyByExample.CountableHomeomorphismGroup (spN3X2ESB7L6PT)) → (TopologyByExample.CountableHomeomorphismGroup (spJOBVIKBRURLX))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (spN3X2ESB7L6PT)) → (TopologyByExample.CountableHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := spJOBVIKBRURLX
    let Y : Type _ := Unit
    exact («conditional_rule.sum-countable-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.CountableHomeomorphismGroup (spN3X2ESB7L6PT)) → (TopologyByExample.CountableHomeomorphismGroup (spJOBVIKBRURLX))) ∧ ((TopologyByExample.CountableHomeomorphismGroup (spN3X2ESB7L6PT)) → (TopologyByExample.CountableHomeomorphismGroup Unit)))
  have h771 : ¬(TopologyByExample.CountableHomeomorphismGroup (spN3X2ESB7L6PT)) := propLogicNACS6WE5I6RT (TopologyByExample.CountableHomeomorphismGroup (spN3X2ESB7L6PT)) (TopologyByExample.CountableHomeomorphismGroup (spJOBVIKBRURLX)) (TopologyByExample.CountableHomeomorphismGroup Unit) fact3IOGH67NEENG h772
  exact h771
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factK2VHRX3ISZX7 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spN3X2ESB7L6PT)) := by
  have h774 : (((TopologyByExample.AbelianHomeomorphismGroup (spN3X2ESB7L6PT)) → (TopologyByExample.AbelianHomeomorphismGroup (spJOBVIKBRURLX))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (spN3X2ESB7L6PT)) → (TopologyByExample.AbelianHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := spJOBVIKBRURLX
    let Y : Type _ := Unit
    exact («conditional_rule.sum-abelian-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.AbelianHomeomorphismGroup (spN3X2ESB7L6PT)) → (TopologyByExample.AbelianHomeomorphismGroup (spJOBVIKBRURLX))) ∧ ((TopologyByExample.AbelianHomeomorphismGroup (spN3X2ESB7L6PT)) → (TopologyByExample.AbelianHomeomorphismGroup Unit)))
  have h773 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spN3X2ESB7L6PT)) := propLogicNACS6WE5I6RT (TopologyByExample.AbelianHomeomorphismGroup (spN3X2ESB7L6PT)) (TopologyByExample.AbelianHomeomorphismGroup (spJOBVIKBRURLX)) (TopologyByExample.AbelianHomeomorphismGroup Unit) factMEZ6T4FO7MGP h774
  exact h773
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQKDIIFNL63N5 : ¬(BaireSpace (spKYA72MMXN4YK)) := by
  have h779 : (Countable (spKYA72MMXN4YK)) → (T1Space (spKYA72MMXN4YK)) → (TopologicalSpace.NoetherianSpace (spKYA72MMXN4YK)) → (BaireSpace (spKYA72MMXN4YK)) → (Finite (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1 h2 h3 h4
    let : Countable (spKYA72MMXN4YK) := h1
    let : T1Space (spKYA72MMXN4YK) := h2
    let : TopologicalSpace.NoetherianSpace (spKYA72MMXN4YK) := h3
    let : BaireSpace (spKYA72MMXN4YK) := h4
    exact («conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := X) : Finite (spKYA72MMXN4YK))
  have h778 : ¬(BaireSpace (spKYA72MMXN4YK)) := propLogicBJIOELIN6UBV (BaireSpace (spKYA72MMXN4YK)) (Countable (spKYA72MMXN4YK)) (Finite (spKYA72MMXN4YK)) (TopologicalSpace.NoetherianSpace (spKYA72MMXN4YK)) (T1Space (spKYA72MMXN4YK)) factIIB4AQ7RBGO6 factJEE7MVX2YQSP factDQHAAO4KT5NT factVOK4WW6H24IE h779
  exact h778
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLXQUWJLVNCVX : ¬(TopologyByExample.HasIsolatedPoint (spKYA72MMXN4YK)) := by
  have h780 : (PreirreducibleSpace (spKYA72MMXN4YK)) → (TopologyByExample.HasIsolatedPoint (spKYA72MMXN4YK)) → (BaireSpace (spKYA72MMXN4YK)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    intro h1 h2
    let : PreirreducibleSpace (spKYA72MMXN4YK) := h1
    let : TopologyByExample.HasIsolatedPoint (spKYA72MMXN4YK) := h2
    exact («conditional_rule.hyperconnected-isolated-point-implies-baire» (X := X) : BaireSpace (spKYA72MMXN4YK))
  have h777 : ¬(TopologyByExample.HasIsolatedPoint (spKYA72MMXN4YK)) := propLogic7P4VMALEVM6E (BaireSpace (spKYA72MMXN4YK)) (TopologyByExample.HasIsolatedPoint (spKYA72MMXN4YK)) (PreirreducibleSpace (spKYA72MMXN4YK)) factB7FJ26B5GT35 factQKDIIFNL63N5 h780
  exact h777
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZUEKEDVVZOA2 : ¬(TopologyByExample.HasIsolatedPoint (spJOBVIKBRURLX)) := by
  have h781 : (((TopologyByExample.HasIsolatedPoint (spKYA72MMXN4YK)) → (TopologyByExample.HasIsolatedPoint (spJOBVIKBRURLX))) ∧ ((TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) → (TopologyByExample.HasIsolatedPoint (spJOBVIKBRURLX))) ∧ ((TopologyByExample.HasIsolatedPoint (spJOBVIKBRURLX)) → (TopologyByExample.HasIsolatedPoint (spKYA72MMXN4YK)) ∨ (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-has-isolated-point-clauses» (X := X) (Y := Y) : ((TopologyByExample.HasIsolatedPoint (spKYA72MMXN4YK)) → (TopologyByExample.HasIsolatedPoint (spJOBVIKBRURLX))) ∧ ((TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) → (TopologyByExample.HasIsolatedPoint (spJOBVIKBRURLX))) ∧ ((TopologyByExample.HasIsolatedPoint (spJOBVIKBRURLX)) → (TopologyByExample.HasIsolatedPoint (spKYA72MMXN4YK)) ∨ (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
  have h776 : ¬(TopologyByExample.HasIsolatedPoint (spJOBVIKBRURLX)) := propLogicJZ4QQWTL2QRT (TopologyByExample.HasIsolatedPoint (spJOBVIKBRURLX)) (TopologyByExample.HasIsolatedPoint (spKYA72MMXN4YK)) (TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) factLXQUWJLVNCVX Shared00.factFVYPX46OYSI4 h781
  exact h776
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition67NT4QFLXTCF : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := by
  have h783 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := TopologyByExample.Spaces.Incidence.Periodic.System.inhabitedSum TopologyByExample.Spaces.Incidence.Periodic.spectrum
  exact h783
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionFWVPDTADM2GU : Nonempty (spJOBVIKBRURLX) := by
  have h784 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := condition67NT4QFLXTCF
  let : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := h784
  have h782 : Nonempty (spJOBVIKBRURLX) := inferInstance
  exact h782
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLBAHTPZAVIV3 : TopologyByExample.TorsionHomeomorphismGroup (spN3X2ESB7L6PT) := by
  have h785 : Nonempty (spJOBVIKBRURLX) := conditionFWVPDTADM2GU
  have h786 : Nonempty Unit := condition5OMHYXXV3FMG
  have h787 : (((DiscreteTopology Unit) → (TopologyByExample.TorsionHomeomorphismGroup (spJOBVIKBRURLX)) → (TopologyByExample.TorsionHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (spJOBVIKBRURLX)) ∨ (TopologyByExample.TorsionHomeomorphismGroup (spN3X2ESB7L6PT)))) := by
    clear * - h785 h786
    let X : Type _ := spJOBVIKBRURLX
    let Y : Type _ := Unit
    let : Nonempty (spJOBVIKBRURLX) := h785
    let : Nonempty Unit := h786
    exact («conditional_rule.sum-nd-torsion-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.TorsionHomeomorphismGroup (spJOBVIKBRURLX)) → (TopologyByExample.TorsionHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (spJOBVIKBRURLX)) ∨ (TopologyByExample.TorsionHomeomorphismGroup (spN3X2ESB7L6PT))))
  have h775 : TopologyByExample.TorsionHomeomorphismGroup (spN3X2ESB7L6PT) := propLogicGBWBT2LMWUJE (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (spJOBVIKBRURLX)) (TopologyByExample.TorsionHomeomorphismGroup (spN3X2ESB7L6PT)) (TopologyByExample.TorsionHomeomorphismGroup (spJOBVIKBRURLX)) (TopologyByExample.TorsionHomeomorphismGroup Unit) Shared00.fact56263QZYBQ4A factIRXUNH5O6RBX Shared00.factYWKN43VUY37S factZUEKEDVVZOA2 h787
  exact h775
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factFJY47MH5HVR6 : TopologyByExample.CompactOpenHomeoGroup (spN3X2ESB7L6PT) := by
  have h789 : Nonempty (spJOBVIKBRURLX) := conditionFWVPDTADM2GU
  have h790 : Nonempty Unit := condition5OMHYXXV3FMG
  have h791 : (((DiscreteTopology Unit) → (TopologyByExample.CompactOpenHomeoGroup (spJOBVIKBRURLX)) → (TopologyByExample.CompactOpenHomeoGroup Unit) → (TopologyByExample.HasIsolatedPoint (spJOBVIKBRURLX)) ∨ (TopologyByExample.CompactOpenHomeoGroup (spN3X2ESB7L6PT)))) := by
    clear * - h789 h790
    let X : Type _ := spJOBVIKBRURLX
    let Y : Type _ := Unit
    let : Nonempty (spJOBVIKBRURLX) := h789
    let : Nonempty Unit := h790
    exact («conditional_rule.sum-nd-compact-open» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.CompactOpenHomeoGroup (spJOBVIKBRURLX)) → (TopologyByExample.CompactOpenHomeoGroup Unit) → (TopologyByExample.HasIsolatedPoint (spJOBVIKBRURLX)) ∨ (TopologyByExample.CompactOpenHomeoGroup (spN3X2ESB7L6PT))))
  have h788 : TopologyByExample.CompactOpenHomeoGroup (spN3X2ESB7L6PT) := propLogicJGQTOUFGTFC2 (TopologyByExample.CompactOpenHomeoGroup (spN3X2ESB7L6PT)) (TopologyByExample.CompactOpenHomeoGroup (spJOBVIKBRURLX)) (TopologyByExample.CompactOpenHomeoGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (spJOBVIKBRURLX)) Shared00.fact56263QZYBQ4A factZT4YRSKGCOMB Shared00.fact6KX7BNVQRFFG factZUEKEDVVZOA2 h791
  exact h788
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOEVSWFXL7W6Q : ¬(TotallyDisconnectedSpace (spJOBVIKBRURLX)) := by
  have h794 : ((TotallyDisconnectedSpace (spJOBVIKBRURLX)) ↔ (TotallyDisconnectedSpace (spKYA72MMXN4YK)) ∧ (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := by
    clear * -
    let X : Type _ := spKYA72MMXN4YK
    let Y : Type _ := TopologyByExample.Spaces.Incidence.Periodic.spectrum.total
    exact («conditional_rule.sum-totally-disconnected» (X := X) (Y := Y) : (TotallyDisconnectedSpace (spJOBVIKBRURLX)) ↔ (TotallyDisconnectedSpace (spKYA72MMXN4YK)) ∧ (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))
  have h793 : ¬(TotallyDisconnectedSpace (spJOBVIKBRURLX)) := propLogicFV2LFWBCLOWO (TotallyDisconnectedSpace (spJOBVIKBRURLX)) (TotallyDisconnectedSpace (spKYA72MMXN4YK)) (TotallyDisconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) Shared00.factA4UHBKNU3NSK h794
  exact h793
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5XQYWHHUHUD6 : ¬(TopologyByExample.HomogeneousSpace (spN3X2ESB7L6PT)) := by
  have h795 : Nonempty (spJOBVIKBRURLX) := conditionFWVPDTADM2GU
  have h796 : Nonempty Unit := condition5OMHYXXV3FMG
  have h797 : (((LocallyCompactSpace (spJOBVIKBRURLX)) → (TopologyByExample.HomogeneousSpace (spN3X2ESB7L6PT)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (spN3X2ESB7L6PT)) → (LocallyCompactSpace (spJOBVIKBRURLX))) ∧ ((TotallyDisconnectedSpace (spJOBVIKBRURLX)) → (TopologyByExample.HomogeneousSpace (spN3X2ESB7L6PT)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (spN3X2ESB7L6PT)) → (TotallyDisconnectedSpace (spJOBVIKBRURLX)))) := by
    clear * - h795 h796
    let X : Type _ := spJOBVIKBRURLX
    let Y : Type _ := Unit
    let : Nonempty (spJOBVIKBRURLX) := h795
    let : Nonempty Unit := h796
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace (spJOBVIKBRURLX)) → (TopologyByExample.HomogeneousSpace (spN3X2ESB7L6PT)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (spN3X2ESB7L6PT)) → (LocallyCompactSpace (spJOBVIKBRURLX))) ∧ ((TotallyDisconnectedSpace (spJOBVIKBRURLX)) → (TopologyByExample.HomogeneousSpace (spN3X2ESB7L6PT)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (spN3X2ESB7L6PT)) → (TotallyDisconnectedSpace (spJOBVIKBRURLX))))
  have h792 : ¬(TopologyByExample.HomogeneousSpace (spN3X2ESB7L6PT)) := propLogicYKPW44Q5KJOU (TopologyByExample.HomogeneousSpace (spN3X2ESB7L6PT)) (LocallyCompactSpace (spJOBVIKBRURLX)) (LocallyCompactSpace Unit) (TotallyDisconnectedSpace (spJOBVIKBRURLX)) (TotallyDisconnectedSpace Unit) factOEVSWFXL7W6Q Shared00.fact6RO6MRN2JPXT h797
  exact h792
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNHW2CWX4RJG3 : ¬(TopologyByExample.BihomogeneousSpace (spN3X2ESB7L6PT)) := by
  have h799 : (TopologyByExample.BihomogeneousSpace (spN3X2ESB7L6PT)) → (TopologyByExample.HomogeneousSpace (spN3X2ESB7L6PT)) := by
    clear * -
    let X : Type _ := spN3X2ESB7L6PT
    intro h1
    let : TopologyByExample.BihomogeneousSpace (spN3X2ESB7L6PT) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (spN3X2ESB7L6PT))
  have h798 : ¬(TopologyByExample.BihomogeneousSpace (spN3X2ESB7L6PT)) := propLogicHSOW4744KAQM (TopologyByExample.BihomogeneousSpace (spN3X2ESB7L6PT)) (TopologyByExample.HomogeneousSpace (spN3X2ESB7L6PT)) fact5XQYWHHUHUD6 h799
  exact h798
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5CZJQNVH3GHY : ¬(PreconnectedSpace (spN3X2ESB7L6PT)) := by
  have h802 : Nonempty (spJOBVIKBRURLX) := conditionFWVPDTADM2GU
  have h803 : Nonempty Unit := condition5OMHYXXV3FMG
  have h804 : (((PreconnectedSpace (spN3X2ESB7L6PT)) → False)) := by
    clear * - h802 h803
    let X : Type _ := spJOBVIKBRURLX
    let Y : Type _ := Unit
    let : Nonempty (spJOBVIKBRURLX) := h802
    let : Nonempty Unit := h803
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (spN3X2ESB7L6PT)) → False))
  have h801 : ¬(PreconnectedSpace (spN3X2ESB7L6PT)) := propLogicR6E4PL2BOPDS (PreconnectedSpace (spN3X2ESB7L6PT)) h804
  exact h801
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factC3YJ2QR2LOG5 : ¬(TotallySeparatedSpace (spN3X2ESB7L6PT)) := by
  have h806 : ((TotallySeparatedSpace (spN3X2ESB7L6PT)) ↔ (TotallySeparatedSpace (spJOBVIKBRURLX)) ∧ (TotallySeparatedSpace Unit)) := by
    clear * -
    let X : Type _ := spJOBVIKBRURLX
    let Y : Type _ := Unit
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (spN3X2ESB7L6PT)) ↔ (TotallySeparatedSpace (spJOBVIKBRURLX)) ∧ (TotallySeparatedSpace Unit))
  have h805 : ¬(TotallySeparatedSpace (spN3X2ESB7L6PT)) := propLogic6X4LPGK4BAIJ (TotallySeparatedSpace (spN3X2ESB7L6PT)) (TotallySeparatedSpace (spJOBVIKBRURLX)) (TotallySeparatedSpace Unit) factASRQP4VKSMRA h806
  exact h805
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factP3LNBVMZWGG4 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spN3X2ESB7L6PT)) := by
  have h807 : (TopologyByExample.StronglyTwoHomogeneousSpace (spN3X2ESB7L6PT)) → (¬(PreconnectedSpace (spN3X2ESB7L6PT))) → (TotallySeparatedSpace (spN3X2ESB7L6PT)) := by
    clear * -
    let X : Type _ := spN3X2ESB7L6PT
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (spN3X2ESB7L6PT) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (spN3X2ESB7L6PT))
  have h800 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spN3X2ESB7L6PT)) := propLogicYFONIEFLNX4A (PreconnectedSpace (spN3X2ESB7L6PT)) (TopologyByExample.StronglyTwoHomogeneousSpace (spN3X2ESB7L6PT)) (TotallySeparatedSpace (spN3X2ESB7L6PT)) fact5CZJQNVH3GHY factC3YJ2QR2LOG5 h807
  exact h800
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factR7MHCW44ZVBW : ¬(DiscreteTopology (spN3X2ESB7L6PT)) := by
  have h810 : ((DiscreteTopology (spN3X2ESB7L6PT)) ↔ (DiscreteTopology (spJOBVIKBRURLX)) ∧ (DiscreteTopology Unit)) := by
    clear * -
    let X : Type _ := spJOBVIKBRURLX
    let Y : Type _ := Unit
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (spN3X2ESB7L6PT)) ↔ (DiscreteTopology (spJOBVIKBRURLX)) ∧ (DiscreteTopology Unit))
  have h809 : ¬(DiscreteTopology (spN3X2ESB7L6PT)) := propLogic6X4LPGK4BAIJ (DiscreteTopology (spN3X2ESB7L6PT)) (DiscreteTopology (spJOBVIKBRURLX)) (DiscreteTopology Unit) factYDOWMVDM56ZD h810
  exact h809
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factX6RA73VE55MS : ¬(TopologyByExample.UniquelyHomogeneousSpace (spN3X2ESB7L6PT)) := by
  have h811 : (TopologyByExample.UniquelyHomogeneousSpace (spN3X2ESB7L6PT)) → (¬(PreconnectedSpace (spN3X2ESB7L6PT))) → (DiscreteTopology (spN3X2ESB7L6PT)) := by
    clear * -
    let X : Type _ := spN3X2ESB7L6PT
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spN3X2ESB7L6PT) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (spN3X2ESB7L6PT))
  have h808 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spN3X2ESB7L6PT)) := propLogicLWJE4IVQAAPA (PreconnectedSpace (spN3X2ESB7L6PT)) (DiscreteTopology (spN3X2ESB7L6PT)) (TopologyByExample.UniquelyHomogeneousSpace (spN3X2ESB7L6PT)) fact5CZJQNVH3GHY factR7MHCW44ZVBW h811
  exact h808
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factS5IUV4GRMSOB : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spN3X2ESB7L6PT)) := by
  have h813 : Nonempty (spJOBVIKBRURLX) := conditionFWVPDTADM2GU
  have h814 : Nonempty Unit := condition5OMHYXXV3FMG
  have h815 : (((DiscreteTopology Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (spN3X2ESB7L6PT)) → (TopologyByExample.HasIsolatedPoint (spJOBVIKBRURLX)) ∨ (TopologyByExample.FinitelyManyOrbitsSpace (spJOBVIKBRURLX)))) := by
    clear * - h813 h814
    let X : Type _ := spJOBVIKBRURLX
    let Y : Type _ := Unit
    let : Nonempty (spJOBVIKBRURLX) := h813
    let : Nonempty Unit := h814
    exact («conditional_rule.sum-nd-finitely-many-orbits-left» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (spN3X2ESB7L6PT)) → (TopologyByExample.HasIsolatedPoint (spJOBVIKBRURLX)) ∨ (TopologyByExample.FinitelyManyOrbitsSpace (spJOBVIKBRURLX))))
  have h812 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spN3X2ESB7L6PT)) := propLogic2I2UEC7WLPYO (DiscreteTopology Unit) (TopologyByExample.FinitelyManyOrbitsSpace (spN3X2ESB7L6PT)) (TopologyByExample.FinitelyManyOrbitsSpace (spJOBVIKBRURLX)) (TopologyByExample.HasIsolatedPoint (spJOBVIKBRURLX)) Shared00.fact56263QZYBQ4A factZUEKEDVVZOA2 factMTJ2IKFRNWGM h815
  exact h812
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factOPLXZI2XHCUN : TopologyByExample.OpenOrbitsSpace (spN3X2ESB7L6PT) := by
  have h817 : ((TopologyByExample.OpenOrbitsSpace (spN3X2ESB7L6PT)) ↔ (TopologyByExample.OpenOrbitsSpace (spJOBVIKBRURLX)) ∧ (TopologyByExample.OpenOrbitsSpace Unit)) := by
    clear * -
    let X : Type _ := spJOBVIKBRURLX
    let Y : Type _ := Unit
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (spN3X2ESB7L6PT)) ↔ (TopologyByExample.OpenOrbitsSpace (spJOBVIKBRURLX)) ∧ (TopologyByExample.OpenOrbitsSpace Unit))
  have h816 : TopologyByExample.OpenOrbitsSpace (spN3X2ESB7L6PT) := propLogicEZ2KJRZJYXM4 (TopologyByExample.OpenOrbitsSpace (spN3X2ESB7L6PT)) (TopologyByExample.OpenOrbitsSpace (spJOBVIKBRURLX)) (TopologyByExample.OpenOrbitsSpace Unit) factSEUOM5VCUARF Shared00.factIQA5ETZ4WE6D h817
  exact h816
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact34BX6AUXXNXN : TopologyByExample.HomeomorphismFixedPointProperty (spN3X2ESB7L6PT) := by
  have h819 : Nonempty (spJOBVIKBRURLX) := conditionFWVPDTADM2GU
  have h820 : Nonempty Unit := condition5OMHYXXV3FMG
  have h821 : (((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (spJOBVIKBRURLX)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (spN3X2ESB7L6PT)))) := by
    clear * - h819 h820
    let X : Type _ := spJOBVIKBRURLX
    let Y : Type _ := Unit
    let : Nonempty (spJOBVIKBRURLX) := h819
    let : Nonempty Unit := h820
    exact («conditional_rule.sum-nd-hfpp-right» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (spJOBVIKBRURLX)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (spN3X2ESB7L6PT))))
  have h818 : TopologyByExample.HomeomorphismFixedPointProperty (spN3X2ESB7L6PT) := propLogicGY2CZYN4FBJT (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (spJOBVIKBRURLX)) (TopologyByExample.HomeomorphismFixedPointProperty (spN3X2ESB7L6PT)) (TopologyByExample.HomeomorphismFixedPointProperty Unit) Shared00.fact56263QZYBQ4A Shared00.factVI2MFZXAHSYN factZUEKEDVVZOA2 h821
  exact h818
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCGWNIEA2DQ2P : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spN3X2ESB7L6PT)) := by
  have h823 : ((TopologyByExample.StronglyLocallyHomogeneousSpace (spN3X2ESB7L6PT)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (spJOBVIKBRURLX)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit)) := by
    clear * -
    let X : Type _ := spJOBVIKBRURLX
    let Y : Type _ := Unit
    exact («conditional_rule.sum-strongly-locally-homogeneous» (X := X) (Y := Y) : (TopologyByExample.StronglyLocallyHomogeneousSpace (spN3X2ESB7L6PT)) ↔ (TopologyByExample.StronglyLocallyHomogeneousSpace (spJOBVIKBRURLX)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit))
  have h822 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spN3X2ESB7L6PT)) := propLogic6X4LPGK4BAIJ (TopologyByExample.StronglyLocallyHomogeneousSpace (spN3X2ESB7L6PT)) (TopologyByExample.StronglyLocallyHomogeneousSpace (spJOBVIKBRURLX)) (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) fact6SUG3MLYACR4 h823
  exact h822
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSMII2FP4CGC6 : TopologyByExample.CountableDenseHomogeneousSpace (spN3X2ESB7L6PT) := by
  have h825 : (TopologyByExample.CountableDenseHomogeneousSpace (spJOBVIKBRURLX)) → (TopologyByExample.CountableDenseHomogeneousSpace Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (spN3X2ESB7L6PT)) := by
    clear * -
    let X : Type _ := spJOBVIKBRURLX
    let Y : Type _ := Unit
    intro h1 h2
    let : TopologyByExample.CountableDenseHomogeneousSpace (spJOBVIKBRURLX) := h1
    let : TopologyByExample.CountableDenseHomogeneousSpace Unit := h2
    exact («conditional_rule.sum-countable-dense-homogeneous» (X := X) (Y := Y) : TopologyByExample.CountableDenseHomogeneousSpace (spN3X2ESB7L6PT))
  have h824 : TopologyByExample.CountableDenseHomogeneousSpace (spN3X2ESB7L6PT) := propLogicNA4FZDH3CX7X (TopologyByExample.CountableDenseHomogeneousSpace (spN3X2ESB7L6PT)) (TopologyByExample.CountableDenseHomogeneousSpace (spJOBVIKBRURLX)) (TopologyByExample.CountableDenseHomogeneousSpace Unit) fact7KAVGIRAW42F Shared00.factMX2RCWVFLGQL h825
  exact h824
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factNYFT5DAJOVST : ¬(CompletelyRegularSpace (spN3X2ESB7L6PT)) := by
  have h828 : ((CompletelyRegularSpace (spN3X2ESB7L6PT)) ↔ (CompletelyRegularSpace (spJOBVIKBRURLX)) ∧ (CompletelyRegularSpace Unit)) := by
    clear * -
    let X : Type _ := spJOBVIKBRURLX
    let Y : Type _ := Unit
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (spN3X2ESB7L6PT)) ↔ (CompletelyRegularSpace (spJOBVIKBRURLX)) ∧ (CompletelyRegularSpace Unit))
  have h827 : ¬(CompletelyRegularSpace (spN3X2ESB7L6PT)) := propLogic6X4LPGK4BAIJ (CompletelyRegularSpace (spN3X2ESB7L6PT)) (CompletelyRegularSpace (spJOBVIKBRURLX)) (CompletelyRegularSpace Unit) fact7XLPR7LWXYFQ h828
  exact h827
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKR4PV526I24C : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spN3X2ESB7L6PT)) := by
  have h829 : (TopologyByExample.AdmitsTopologicalGroupStructure (spN3X2ESB7L6PT)) → (CompletelyRegularSpace (spN3X2ESB7L6PT)) := by
    clear * -
    let X : Type _ := spN3X2ESB7L6PT
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (spN3X2ESB7L6PT) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (spN3X2ESB7L6PT))
  have h826 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spN3X2ESB7L6PT)) := propLogicHSOW4744KAQM (TopologyByExample.AdmitsTopologicalGroupStructure (spN3X2ESB7L6PT)) (CompletelyRegularSpace (spN3X2ESB7L6PT)) factNYFT5DAJOVST h829
  exact h826
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact5QGJDQ2EECCY : T1Space (spN3X2ESB7L6PT) := by
  have h831 : ((T1Space (spN3X2ESB7L6PT)) ↔ (T1Space (spJOBVIKBRURLX)) ∧ (T1Space Unit)) := by
    clear * -
    let X : Type _ := spJOBVIKBRURLX
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (spN3X2ESB7L6PT)) ↔ (T1Space (spJOBVIKBRURLX)) ∧ (T1Space Unit))
  have h830 : T1Space (spN3X2ESB7L6PT) := propLogicEZ2KJRZJYXM4 (T1Space (spN3X2ESB7L6PT)) (T1Space (spJOBVIKBRURLX)) (T1Space Unit) factTSCHGFTRWKPM Shared00.factGXCD5IOTW6PQ h831
  exact h830
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKWQXRF4SOPRP : ¬(T2Space (spN3X2ESB7L6PT)) := by
  have h833 : ((T2Space (spN3X2ESB7L6PT)) ↔ (T2Space (spJOBVIKBRURLX)) ∧ (T2Space Unit)) := by
    clear * -
    let X : Type _ := spJOBVIKBRURLX
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (spN3X2ESB7L6PT)) ↔ (T2Space (spJOBVIKBRURLX)) ∧ (T2Space Unit))
  have h832 : ¬(T2Space (spN3X2ESB7L6PT)) := propLogic6X4LPGK4BAIJ (T2Space (spN3X2ESB7L6PT)) (T2Space (spJOBVIKBRURLX)) (T2Space Unit) factKCXPO45HUJQN h833
  exact h832
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMQV25WNKVIUK : ¬(CompactSpace (spN3X2ESB7L6PT)) := by
  have h835 : ((CompactSpace (spN3X2ESB7L6PT)) ↔ (CompactSpace (spJOBVIKBRURLX)) ∧ (CompactSpace Unit)) := by
    clear * -
    let X : Type _ := spJOBVIKBRURLX
    let Y : Type _ := Unit
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (spN3X2ESB7L6PT)) ↔ (CompactSpace (spJOBVIKBRURLX)) ∧ (CompactSpace Unit))
  have h834 : ¬(CompactSpace (spN3X2ESB7L6PT)) := propLogic6X4LPGK4BAIJ (CompactSpace (spN3X2ESB7L6PT)) (CompactSpace (spJOBVIKBRURLX)) (CompactSpace Unit) factRJ46N63ROAW4 h835
  exact h834
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factMOUYGSDNHPTQ : ¬(TopologicalSpace.MetrizableSpace (spN3X2ESB7L6PT)) := by
  have h837 : ((TopologicalSpace.MetrizableSpace (spN3X2ESB7L6PT)) ↔ (TopologicalSpace.MetrizableSpace (spJOBVIKBRURLX)) ∧ (TopologicalSpace.MetrizableSpace Unit)) := by
    clear * -
    let X : Type _ := spJOBVIKBRURLX
    let Y : Type _ := Unit
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (spN3X2ESB7L6PT)) ↔ (TopologicalSpace.MetrizableSpace (spJOBVIKBRURLX)) ∧ (TopologicalSpace.MetrizableSpace Unit))
  have h836 : ¬(TopologicalSpace.MetrizableSpace (spN3X2ESB7L6PT)) := propLogic6X4LPGK4BAIJ (TopologicalSpace.MetrizableSpace (spN3X2ESB7L6PT)) (TopologicalSpace.MetrizableSpace (spJOBVIKBRURLX)) (TopologicalSpace.MetrizableSpace Unit) factPQ5MGWJD7CGR h837
  exact h836
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factAU4DP7BFWEMI : ¬(Finite (spN3X2ESB7L6PT)) := by
  have h839 : ((Finite (spN3X2ESB7L6PT)) ↔ (Finite (spJOBVIKBRURLX)) ∧ (Finite Unit)) := by
    clear * -
    let X : Type _ := spJOBVIKBRURLX
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (spN3X2ESB7L6PT)) ↔ (Finite (spJOBVIKBRURLX)) ∧ (Finite Unit))
  have h838 : ¬(Finite (spN3X2ESB7L6PT)) := propLogic6X4LPGK4BAIJ (Finite (spN3X2ESB7L6PT)) (Finite (spJOBVIKBRURLX)) (Finite Unit) factBFGRPMXMEAFK h839
  exact h838
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJ4TCVMFJPVUT : T0Space (spN3X2ESB7L6PT) := by
  have h841 : ((T0Space (spN3X2ESB7L6PT)) ↔ (T0Space (spJOBVIKBRURLX)) ∧ (T0Space Unit)) := by
    clear * -
    let X : Type _ := spJOBVIKBRURLX
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (spN3X2ESB7L6PT)) ↔ (T0Space (spJOBVIKBRURLX)) ∧ (T0Space Unit))
  have h840 : T0Space (spN3X2ESB7L6PT) := propLogicEZ2KJRZJYXM4 (T0Space (spN3X2ESB7L6PT)) (T0Space (spJOBVIKBRURLX)) (T0Space Unit) factCUI6HJFKNL7O Shared00.fact4D5NKS2MQEVE h841
  exact h840
-- 00000011101101011100100: rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness3 : (¬(TopologyByExample.RigidSpace ℚ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℚ)) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ℚ)) ∧ (TopologyByExample.HomogeneousSpace ℚ) ∧ (TopologyByExample.BihomogeneousSpace ℚ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℚ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℚ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℚ) ∧ (TopologyByExample.OpenOrbitsSpace ℚ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℚ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℚ) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ℚ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℚ) ∧ (T1Space ℚ) ∧ (T2Space ℚ) ∧ (¬(CompactSpace ℚ)) ∧ (¬(PreconnectedSpace ℚ)) ∧ (TopologicalSpace.MetrizableSpace ℚ) ∧ (¬(DiscreteTopology ℚ)) ∧ (¬(Finite ℚ)) := ⟨Shared00.factTRGBMFEKJIF7, Shared00.fact7EQINWRP472L, Shared00.factNDGUE3DKGF5B, Shared00.factVB3OQEJ4QTZB, Shared00.factSYIHSXRXKQKS, Shared00.factMRH5ZYG2GP5W, Shared00.factWEGJ4443DYAA, Shared00.factGSPP4FJW4EBX, factTKGRE3WPD4JF, factKPALXDYWNNS6, Shared00.fact5LPXRI2PJLQO, Shared00.factCAS2FOGCFRA2, Shared00.factW6TLUGK3QQ6P, Shared00.factP34UYUP44HC3, factELCI73MRWDRH, Shared00.factT575B5UAXTUT, Shared00.fact4SCEPGJRVRKA, Shared00.factSBGRYH22XIHE, Shared00.factTHHTKWQCMWS4, fact4AM3TS6G3P6I, Shared00.fact4H27NW7CKQTJ, Shared00.fact2YZ2OCMPAORA, Shared00.factFZLFXRBMOZVK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises3 : Core.studyRow (ℚ) = (fun i ↦ (1289664 : Nat).testBit i.val) :=
  Core.mk_realises 1289664 (dec_false Shared00.factTRGBMFEKJIF7) (dec_false Shared00.fact7EQINWRP472L) (dec_false Shared00.factNDGUE3DKGF5B) (dec_false Shared00.factVB3OQEJ4QTZB) (dec_false Shared00.factSYIHSXRXKQKS) (dec_false Shared00.factMRH5ZYG2GP5W) (dec_true Shared00.factWEGJ4443DYAA) (dec_true Shared00.factGSPP4FJW4EBX) (dec_true factTKGRE3WPD4JF) (dec_false factKPALXDYWNNS6) (dec_true Shared00.fact5LPXRI2PJLQO) (dec_true Shared00.factCAS2FOGCFRA2) (dec_false Shared00.factW6TLUGK3QQ6P) (dec_true Shared00.factP34UYUP44HC3) (dec_false factELCI73MRWDRH) (dec_true Shared00.factT575B5UAXTUT) (dec_true Shared00.fact4SCEPGJRVRKA) (dec_true Shared00.factSBGRYH22XIHE) (dec_false Shared00.factTHHTKWQCMWS4) (dec_false fact4AM3TS6G3P6I) (dec_true Shared00.fact4H27NW7CKQTJ) (dec_false Shared00.fact2YZ2OCMPAORA) (dec_false Shared00.factFZLFXRBMOZVK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow3 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1289664 : Nat).testBit i.val) :=
  ⟨(ℚ), inferInstance, Shared00.factIOM4M4HLG6WU, realises3⟩
-- 00000111001101111100100: punctured-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness22 : (¬(TopologyByExample.RigidSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℝ ⊕ ℝ))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℝ ⊕ ℝ)) ∧ (TopologyByExample.HomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.BihomogeneousSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℝ ⊕ ℝ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℝ ⊕ ℝ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.OpenOrbitsSpace (ℝ ⊕ ℝ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℝ ⊕ ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ)) ∧ (T1Space (ℝ ⊕ ℝ)) ∧ (T2Space (ℝ ⊕ ℝ)) ∧ (¬(CompactSpace (ℝ ⊕ ℝ))) ∧ (¬(PreconnectedSpace (ℝ ⊕ ℝ))) ∧ (TopologicalSpace.MetrizableSpace (ℝ ⊕ ℝ)) ∧ (¬(DiscreteTopology (ℝ ⊕ ℝ))) ∧ (¬(Finite (ℝ ⊕ ℝ))) := ⟨factQXGHOHG7QR2S, factM2W3Y32LTCTK, factQHRQL3MDE45S, fact7XOOK54LYN22, factLW3Z7ILFMCZZ, factE5H74LJSYTXI, factW6TS4AXLKZ7I, factHJI7UOLWHZW5, fact7NXASRN32UOC, factEKW3FEHLYZJ7, factFBFH5D4XVFSC, factUI7SUBMDE7HY, factDB4PEXOC6PWZ, factFJRLYN46S2Q6, factVIFHJ2UV4YAL, factSMHWKAWIE5FM, factJZIJUXSEBSHH, factOHA667NIC4QV, factTYFTCGADRKQ6, factLVEMYTBIQ26Y, factSVHX3BL2TR4R, factX2OEBAQOSGBN, factBVKACHXEZZMV⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises22 : Core.studyRow (ℝ ⊕ ℝ) = (fun i ↦ (1305824 : Nat).testBit i.val) :=
  Core.mk_realises 1305824 (dec_false factQXGHOHG7QR2S) (dec_false factM2W3Y32LTCTK) (dec_false factQHRQL3MDE45S) (dec_false fact7XOOK54LYN22) (dec_false factLW3Z7ILFMCZZ) (dec_true factE5H74LJSYTXI) (dec_true factW6TS4AXLKZ7I) (dec_true factHJI7UOLWHZW5) (dec_false fact7NXASRN32UOC) (dec_false factEKW3FEHLYZJ7) (dec_true factFBFH5D4XVFSC) (dec_true factUI7SUBMDE7HY) (dec_false factDB4PEXOC6PWZ) (dec_true factFJRLYN46S2Q6) (dec_true factVIFHJ2UV4YAL) (dec_true factSMHWKAWIE5FM) (dec_true factJZIJUXSEBSHH) (dec_true factOHA667NIC4QV) (dec_false factTYFTCGADRKQ6) (dec_false factLVEMYTBIQ26Y) (dec_true factSVHX3BL2TR4R) (dec_false factX2OEBAQOSGBN) (dec_false factBVKACHXEZZMV)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow22 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1305824 : Nat).testBit i.val) :=
  ⟨(ℝ ⊕ ℝ), inferInstance, factPTHRPOKP6UQT, realises22⟩
-- 11111100000010000001000: right-order-reverse-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologyByExample.HomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(T1Space (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(T2Space (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(CompactSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (PreconnectedSpace (Topology.WithUpper ℕᵒᵈ)) ∧ (¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ))) ∧ (¬(Finite (Topology.WithUpper ℕᵒᵈ))) := ⟨fact3MNPQNFI7NOB, factA26X6GIV6GID, factBJ72BSQBR3FC, factLVSQ4YLNT6AI, factHRQPQ73YYJJS, factUAWXSWXNOORU, factPC2ZT4J2ASO2, fact7Q5UUJGNNOMQ, factIFRAQAKSA6JN, factCA67OQKW4RRN, factDSR7AT5TGLVD, factCP7YTX35HX3O, factK6NUSRYCPAFY, factFEYB4DCDRVYW, factM57TDSZCIEDT, factBC2KT5VBHZA3, factEOFFNJWO4Z26, factLUSDERJUFNVA, factMISWSTGFK7EC, fact4KIHYOWLI5N2, factDYUMD6O5ZNXR, factMUJN2T3JJINK, fact6LAXIQWWGOJY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow (Topology.WithUpper ℕᵒᵈ) = (fun i ↦ (528447 : Nat).testBit i.val) :=
  Core.mk_realises 528447 (dec_true fact3MNPQNFI7NOB) (dec_true factA26X6GIV6GID) (dec_true factBJ72BSQBR3FC) (dec_true factLVSQ4YLNT6AI) (dec_true factHRQPQ73YYJJS) (dec_true factUAWXSWXNOORU) (dec_false factPC2ZT4J2ASO2) (dec_false fact7Q5UUJGNNOMQ) (dec_false factIFRAQAKSA6JN) (dec_false factCA67OQKW4RRN) (dec_false factDSR7AT5TGLVD) (dec_false factCP7YTX35HX3O) (dec_true factK6NUSRYCPAFY) (dec_false factFEYB4DCDRVYW) (dec_false factM57TDSZCIEDT) (dec_false factBC2KT5VBHZA3) (dec_false factEOFFNJWO4Z26) (dec_false factLUSDERJUFNVA) (dec_false factMISWSTGFK7EC) (dec_true fact4KIHYOWLI5N2) (dec_false factDYUMD6O5ZNXR) (dec_false factMUJN2T3JJINK) (dec_false fact6LAXIQWWGOJY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528447 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpper ℕᵒᵈ), inferInstance, factNPFRKIT7BXAY, realises48⟩
-- 00110010011100001001000: cofinite-refinement-gap-grid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (¬(T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (PreconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) := ⟨Shared00.factCM4Q4IFAYPON, Shared00.factQSIABFFHMYRT, Shared00.factJ3WUU2TYBAEO, Shared00.fact6ESMES743OH4, Shared00.factRKMAGYXCFDVR, Shared00.factHHT4JDKN7YMF, Shared00.fact2JDOX44FMEC7, factFGDM3NMTXD6P, factCAHWSO6UGL5C, Shared00.factWZQHC5WAEYIK, Shared00.factM2YDUXESEJBR, Shared00.factYA2WL3K4XKAM, Shared00.factFDBUQYQ5E3E5, Shared00.factEHFS3RAZDIXI, factZ7OOQXJOD4L7, factOAB4V6HPIWRO, Shared00.factPYRFGZ3IZ5MH, Shared00.factIZW72JJMVT4V, Shared00.factZXMNPP5GK5O7, factCDZPGPTSJE5H, Shared00.factEJJFYRDH7R24, Shared00.factIT5QGQEEZWQH, Shared00.factZNN4J424RMYD⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) = (fun i ↦ (593484 : Nat).testBit i.val) :=
  Core.mk_realises 593484 (dec_false Shared00.factCM4Q4IFAYPON) (dec_false Shared00.factQSIABFFHMYRT) (dec_true Shared00.factJ3WUU2TYBAEO) (dec_true Shared00.fact6ESMES743OH4) (dec_false Shared00.factRKMAGYXCFDVR) (dec_false Shared00.factHHT4JDKN7YMF) (dec_true Shared00.fact2JDOX44FMEC7) (dec_false factFGDM3NMTXD6P) (dec_false factCAHWSO6UGL5C) (dec_true Shared00.factWZQHC5WAEYIK) (dec_true Shared00.factM2YDUXESEJBR) (dec_true Shared00.factYA2WL3K4XKAM) (dec_false Shared00.factFDBUQYQ5E3E5) (dec_false Shared00.factEHFS3RAZDIXI) (dec_false factZ7OOQXJOD4L7) (dec_false factOAB4V6HPIWRO) (dec_true Shared00.factPYRFGZ3IZ5MH) (dec_false Shared00.factIZW72JJMVT4V) (dec_false Shared00.factZXMNPP5GK5O7) (dec_true factCDZPGPTSJE5H) (dec_false Shared00.factEJJFYRDH7R24) (dec_false Shared00.factIT5QGQEEZWQH) (dec_false Shared00.factZNN4J424RMYD)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (593484 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X), inferInstance, Shared00.fact2DVPFTSIWXY7, realises75⟩
-- 00101110011100001011000: incidence-nonabelian-torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) := ⟨fact2JZ5UUCMZ6QT, factUFN2K6JJDM6O, factHK2IXTNI7RRC, fact3YS6O62ATBSA, factSK3WTCQKJSGV, factZKN5BOKDKZSV, factTE6E7PTM4ZNU, fact6XFN4QAPUTLT, factYKXFSU4RGYY7, factJABW5O7GFBRT, factMWLIKE2FTVFJ, fact6QJ4D6LP3WFU, factSMILUN5Y6DTD, factP57UQHXQM3LR, factTNRHYNNXBJ2M, factEDYKKXEC6LCO, factJEE7MVX2YQSP, factIKW46DE2LRAC, fact6XUGRG5R2R6J, factGXXVPBJFPMQL, factYVVYWOO3DBXY, factRHSTYAX2KI6Y, factVOK4WW6H24IE⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) = (fun i ↦ (855668 : Nat).testBit i.val) :=
  Core.mk_realises 855668 (dec_false fact2JZ5UUCMZ6QT) (dec_false factUFN2K6JJDM6O) (dec_true factHK2IXTNI7RRC) (dec_false fact3YS6O62ATBSA) (dec_true factSK3WTCQKJSGV) (dec_true factZKN5BOKDKZSV) (dec_true factTE6E7PTM4ZNU) (dec_false fact6XFN4QAPUTLT) (dec_false factYKXFSU4RGYY7) (dec_true factJABW5O7GFBRT) (dec_true factMWLIKE2FTVFJ) (dec_true fact6QJ4D6LP3WFU) (dec_false factSMILUN5Y6DTD) (dec_false factP57UQHXQM3LR) (dec_false factTNRHYNNXBJ2M) (dec_false factEDYKKXEC6LCO) (dec_true factJEE7MVX2YQSP) (dec_false factIKW46DE2LRAC) (dec_true fact6XUGRG5R2R6J) (dec_true factGXXVPBJFPMQL) (dec_false factYVVYWOO3DBXY) (dec_false factRHSTYAX2KI6Y) (dec_false factVOK4WW6H24IE)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (855668 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic), inferInstance, fact7BIJCFAQEN3C, realises83⟩
-- 00000000001000001000000: sum(closed-annulus, cofinite-refinement-gap-grid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (¬(TopologyByExample.RigidSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (T1Space ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(T2Space ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(CompactSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(PreconnectedSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(DiscreteTopology ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) ∧ (¬(Finite ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)))) := ⟨factCMWHKACKH6OP, factA2W66ZEDT4JZ, factCSC2QCZMQBAJ, factZDVWBX4DP67W, factTBOMUKB5Y26G, factQND4KW4IIBXJ, factT4BELFJM27U7, factI35FLUVU3BSZ, factUAGSWQDGPVV6, fact7QC7Y6HIHFUU, factJGLKGTFWRK6E, factBUD76HVZLT2I, fact7KTLD3BEYS5B, factN3L5OLPCL5KY, factKCZBCUKWDDP2, factZRFFW24NJAGO, fact7UUDSYT3PCMH, factNKPST4FKB43G, factBP7PPEZ7CMHC, factU5RABOTJPQN5, factHW5E62SR6R6L, factQON3KJKCLTJS, factDOKKJZ5WHMTA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) = (fun i ↦ (66560 : Nat).testBit i.val) :=
  Core.mk_realises 66560 (dec_false factCMWHKACKH6OP) (dec_false factA2W66ZEDT4JZ) (dec_false factCSC2QCZMQBAJ) (dec_false factZDVWBX4DP67W) (dec_false factTBOMUKB5Y26G) (dec_false factQND4KW4IIBXJ) (dec_false factT4BELFJM27U7) (dec_false factI35FLUVU3BSZ) (dec_false factUAGSWQDGPVV6) (dec_false fact7QC7Y6HIHFUU) (dec_true factJGLKGTFWRK6E) (dec_false factBUD76HVZLT2I) (dec_false fact7KTLD3BEYS5B) (dec_false factN3L5OLPCL5KY) (dec_false factKCZBCUKWDDP2) (dec_false factZRFFW24NJAGO) (dec_true fact7UUDSYT3PCMH) (dec_false factNKPST4FKB43G) (dec_false factBP7PPEZ7CMHC) (dec_false factU5RABOTJPQN5) (dec_false factHW5E62SR6R6L) (dec_false factQON3KJKCLTJS) (dec_false factDOKKJZ5WHMTA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (66560 : Nat).testBit i.val) :=
  ⟨((Circle × unitInterval) ⊕ (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)), inferInstance, factYCXTBXMBXXW7, realises93⟩
-- 00000000001101001100000: sum(cantor-cube-continuum, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness109 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (T1Space ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (T2Space ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ))) ∧ (¬(CompactSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) ∧ (¬(Finite ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)))) := ⟨factUEKXXJ6GILN2, fact7EPFOR3DCJC2, factXEX3UUWZBULD, factMYNTVYZ7GSZE, factMSGQ5P73MGLW, factIZAD6UVLI4UT, fact52UE6YIQE4O6, factPJKVCPOGXHYW, factOBQBYTSUMIGR, factXH47KAOB5WRY, factERPCPDEI5TH7, factP2FRCOUJGSLE, factHFC4IK5BN75J, fact2EEZGCSAYVHD, factZP2C646ZM4MV, factZKVNJBTQ3S5V, fact2MBY5JED3HWW, factDB2TSBEF2BFU, factXQ7OQEUDTHGC, factXVQ7YILEQQLL, factUJUSWPH3JPX4, factHTQUY3J6ZW75, factA42DUXKRODF7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises109 : Core.studyRow ((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)) = (fun i ↦ (207872 : Nat).testBit i.val) :=
  Core.mk_realises 207872 (dec_false factUEKXXJ6GILN2) (dec_false fact7EPFOR3DCJC2) (dec_false factXEX3UUWZBULD) (dec_false factMYNTVYZ7GSZE) (dec_false factMSGQ5P73MGLW) (dec_false factIZAD6UVLI4UT) (dec_false fact52UE6YIQE4O6) (dec_false factPJKVCPOGXHYW) (dec_false factOBQBYTSUMIGR) (dec_false factXH47KAOB5WRY) (dec_true factERPCPDEI5TH7) (dec_true factP2FRCOUJGSLE) (dec_false factHFC4IK5BN75J) (dec_true fact2EEZGCSAYVHD) (dec_false factZP2C646ZM4MV) (dec_false factZKVNJBTQ3S5V) (dec_true fact2MBY5JED3HWW) (dec_true factDB2TSBEF2BFU) (dec_false factXQ7OQEUDTHGC) (dec_false factXVQ7YILEQQLL) (dec_false factUJUSWPH3JPX4) (dec_false factHTQUY3J6ZW75) (dec_false factA42DUXKRODF7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (207872 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorCubeContinuum.Space) ⊕ (ℚ)), inferInstance, factW4DR2ZSYEC2J, realises109⟩
-- 00000000001101101100000: sum(baire-metric-c, cantor-cube-continuum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness113 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (T2Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)))) := ⟨factKEIEEU6M2CFL, factMFTQ6D3KZZ3W, factN56IFBYONVKF, fact6AR7FVMMVSG6, fact243AYQJXLP5H, factB2KRZEED2C5Z, factXLWZFKCWYYHJ, factUST4C2TU4UQV, factG7WC6QRCWJQM, factAXDHHYZKZNY2, fact2EBWN3G5PXWO, factANHA5JJYBRXV, factFFMGPTMBGIBZ, factDQI2SNBOTAAX, factBQU55VUT35TT, factQNMZZJYTQUOW, factNULS5YXVZAWQ, factW2DASF766PWX, factDPLEZZDHMWBW, factSH6B3JJ7AOSP, factH5FJCO64ULDZ, fact5P3CYUHOKTMI, factC5SZM3LIGWQ4⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises113 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)) = (fun i ↦ (224256 : Nat).testBit i.val) :=
  Core.mk_realises 224256 (dec_false factKEIEEU6M2CFL) (dec_false factMFTQ6D3KZZ3W) (dec_false factN56IFBYONVKF) (dec_false fact6AR7FVMMVSG6) (dec_false fact243AYQJXLP5H) (dec_false factB2KRZEED2C5Z) (dec_false factXLWZFKCWYYHJ) (dec_false factUST4C2TU4UQV) (dec_false factG7WC6QRCWJQM) (dec_false factAXDHHYZKZNY2) (dec_true fact2EBWN3G5PXWO) (dec_true factANHA5JJYBRXV) (dec_false factFFMGPTMBGIBZ) (dec_true factDQI2SNBOTAAX) (dec_true factBQU55VUT35TT) (dec_false factQNMZZJYTQUOW) (dec_true factNULS5YXVZAWQ) (dec_true factW2DASF766PWX) (dec_false factDPLEZZDHMWBW) (dec_false factSH6B3JJ7AOSP) (dec_false factH5FJCO64ULDZ) (dec_false fact5P3CYUHOKTMI) (dec_false factC5SZM3LIGWQ4)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (224256 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) ⊕ (TopologyByExample.CantorCubeContinuum.Space)), inferInstance, factRYX4S3Z3FZAI, realises113⟩
-- 00000000001111001100100: sum(one-point-space, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (ℚ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (ℚ))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (ℚ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (ℚ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (ℚ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (ℚ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (ℚ)))) ∧ (T1Space ((Unit) ⊕ (ℚ))) ∧ (T2Space ((Unit) ⊕ (ℚ))) ∧ (¬(CompactSpace ((Unit) ⊕ (ℚ)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (ℚ)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (ℚ))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (ℚ)))) ∧ (¬(Finite ((Unit) ⊕ (ℚ)))) := ⟨factWDK2M6YVUQUQ, factQYDYYYGODGAD, factMX3QYQ3E7CTA, factYJP7D7DUW27R, factTC3RCYRP2QQM, factYVH5X4MR2KH4, factPMC2RFCOBELH, factCC2NJ2DB7UVN, factWS2J2M2FAW76, factNP7ZV3LT3MJ6, factNRQDI5MOPXON, factAN7VP7MH344Y, fact4BGS33EDXEHS, factN6LHXCJUTSCA, fact6YZGXLAQUN5A, factD34PMP4CTVHF, factCVPF5R7LR4ZC, factPLPGD7IO2FP7, factJEMLSDL6FQQB, factIF4PH5UTVNQN, factVPM36Z67JELK, factPRREBRCOMEIP, factCHYYQ7DCLFUH⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((Unit) ⊕ (ℚ)) = (fun i ↦ (1260544 : Nat).testBit i.val) :=
  Core.mk_realises 1260544 (dec_false factWDK2M6YVUQUQ) (dec_false factQYDYYYGODGAD) (dec_false factMX3QYQ3E7CTA) (dec_false factYJP7D7DUW27R) (dec_false factTC3RCYRP2QQM) (dec_false factYVH5X4MR2KH4) (dec_false factPMC2RFCOBELH) (dec_false factCC2NJ2DB7UVN) (dec_false factWS2J2M2FAW76) (dec_false factNP7ZV3LT3MJ6) (dec_true factNRQDI5MOPXON) (dec_true factAN7VP7MH344Y) (dec_true fact4BGS33EDXEHS) (dec_true factN6LHXCJUTSCA) (dec_false fact6YZGXLAQUN5A) (dec_false factD34PMP4CTVHF) (dec_true factCVPF5R7LR4ZC) (dec_true factPLPGD7IO2FP7) (dec_false factJEMLSDL6FQQB) (dec_false factIF4PH5UTVNQN) (dec_true factVPM36Z67JELK) (dec_false factPRREBRCOMEIP) (dec_false factCHYYQ7DCLFUH)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1260544 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (ℚ)), inferInstance, factVV4EHA2ALJZJ, realises116⟩
-- 00000000001111101100100: sum(baire-metric-c, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness119 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (T2Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) := ⟨factVABM4GO5DVIF, factBXDOCMUMI4DZ, factDGMQX5BNC3QL, factDU7LIKJUW2JX, factJLNCXPEBR5XR, fact2VYGSFEJMNPT, factOQE2M4NAXDNW, factHER2LTZJGR3F, fact6GXBRR7RV6BH, factMPFNH5P3KKOT, factGZLTPIGMWD7O, factJTO7OTFKAIGK, factHIMCXURNJXHI, fact4NYWU3VY3ME3, factMIOHWJBHFC4V, fact3I26IPEI4W5X, factHTFMB6YGLPGP, factRMY5KKDATYVP, factD5S5FQAIEUUJ, factVGLJ6YMM3VBI, factT2ZYNOIK2RMY, factGWTHSBK4O6U6, factDFZLOTBETEJA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises119 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)) = (fun i ↦ (1276928 : Nat).testBit i.val) :=
  Core.mk_realises 1276928 (dec_false factVABM4GO5DVIF) (dec_false factBXDOCMUMI4DZ) (dec_false factDGMQX5BNC3QL) (dec_false factDU7LIKJUW2JX) (dec_false factJLNCXPEBR5XR) (dec_false fact2VYGSFEJMNPT) (dec_false factOQE2M4NAXDNW) (dec_false factHER2LTZJGR3F) (dec_false fact6GXBRR7RV6BH) (dec_false factMPFNH5P3KKOT) (dec_true factGZLTPIGMWD7O) (dec_true factJTO7OTFKAIGK) (dec_true factHIMCXURNJXHI) (dec_true fact4NYWU3VY3ME3) (dec_true factMIOHWJBHFC4V) (dec_false fact3I26IPEI4W5X) (dec_true factHTFMB6YGLPGP) (dec_true factRMY5KKDATYVP) (dec_false factD5S5FQAIEUUJ) (dec_false factVGLJ6YMM3VBI) (dec_true factT2ZYNOIK2RMY) (dec_false factGWTHSBK4O6U6) (dec_false factDFZLOTBETEJA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1276928 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)), inferInstance, factJYZUZ5MTC7PY, realises119⟩
-- 00101100001010000011000: closed-extension(incidence-nonabelian-torsion)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)))) := ⟨fact4IYOL7FNWDPM, factWEUQC5TCIFPW, factBA72PPQ4P24F, factNWQWPIBJWWI3, factMHUU3VRYESSE, factDTRUGAXAGLEP, factE7GP7HLN7LIB, factDEAMBZCJUDWJ, factGCTUNYYKCVN5, fact525OFJ5V27WQ, fact2JL2WF27YCGG, fact4Z7PN4MAX3SW, fact3UCXEWAC6PQV, factVKHPSQUT5KVA, factMDIQTPTWHLCU, factFBGYNMY3V33Q, factBLSWFTBAUOCS, fact7H3H2AL5JT66, factK6AATVUKASJE, factM5ZL3XXDV5HJ, fact27ADNEES34HW, factIPUV7W5KD4UK, factLH43DXV3BWKE⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) = (fun i ↦ (791604 : Nat).testBit i.val) :=
  Core.mk_realises 791604 (dec_false fact4IYOL7FNWDPM) (dec_false factWEUQC5TCIFPW) (dec_true factBA72PPQ4P24F) (dec_false factNWQWPIBJWWI3) (dec_true factMHUU3VRYESSE) (dec_true factDTRUGAXAGLEP) (dec_false factE7GP7HLN7LIB) (dec_false factDEAMBZCJUDWJ) (dec_false factGCTUNYYKCVN5) (dec_false fact525OFJ5V27WQ) (dec_true fact2JL2WF27YCGG) (dec_false fact4Z7PN4MAX3SW) (dec_true fact3UCXEWAC6PQV) (dec_false factVKHPSQUT5KVA) (dec_false factMDIQTPTWHLCU) (dec_false factFBGYNMY3V33Q) (dec_false factBLSWFTBAUOCS) (dec_false fact7H3H2AL5JT66) (dec_true factK6AATVUKASJE) (dec_true factM5ZL3XXDV5HJ) (dec_false fact27ADNEES34HW) (dec_false factIPUV7W5KD4UK) (dec_false factLH43DXV3BWKE)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (791604 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)), inferInstance, factAP5VL3EQD27J, realises169⟩
-- 00110000001110001000000: sum(cofinite-refinement-gap-grid, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness173 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (T1Space ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (¬(T2Space ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(CompactSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(Finite ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) := ⟨factAGWCOVXGDTDC, factYYNVRXNVFJGX, factXIDQLJFZKDG3, factY2YEG5NCXB5C, factKHXU6QT3SVTW, fact3KJWN3CD7KJZ, factNZ27RM2WSTTY, factHIEVZZKHXMDD, fact6X22HMQ3SFSL, factECXBOV7VGIN4, factJP2ZIGKWQUVK, fact6NLCOA6NBLLA, factV22WKKFLASKK, factPSDOT5WOT2TB, fact26GSYPBJ2FZ4, factBLJ4YGKZ4IKK, fact7K4JFAFZ6UI7, factPTYPL4PNXZQ5, factRDQIOWLI6K77, fact2N4DE2BHFW6V, factBQ4QY7SSXL4Q, fact5LJHUCXA2YEF, factUXEBU4CD4QJY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises173 : Core.studyRow ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)) = (fun i ↦ (72716 : Nat).testBit i.val) :=
  Core.mk_realises 72716 (dec_false factAGWCOVXGDTDC) (dec_false factYYNVRXNVFJGX) (dec_true factXIDQLJFZKDG3) (dec_true factY2YEG5NCXB5C) (dec_false factKHXU6QT3SVTW) (dec_false fact3KJWN3CD7KJZ) (dec_false factNZ27RM2WSTTY) (dec_false factHIEVZZKHXMDD) (dec_false fact6X22HMQ3SFSL) (dec_false factECXBOV7VGIN4) (dec_true factJP2ZIGKWQUVK) (dec_true fact6NLCOA6NBLLA) (dec_true factV22WKKFLASKK) (dec_false factPSDOT5WOT2TB) (dec_false fact26GSYPBJ2FZ4) (dec_false factBLJ4YGKZ4IKK) (dec_true fact7K4JFAFZ6UI7) (dec_false factPTYPL4PNXZQ5) (dec_false factRDQIOWLI6K77) (dec_false fact2N4DE2BHFW6V) (dec_false factBQ4QY7SSXL4Q) (dec_false fact5LJHUCXA2YEF) (dec_false factUXEBU4CD4QJY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow173 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (72716 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)), inferInstance, fact4OEPIVVI6WDY, realises173⟩
-- 00001100000100101000000: sum(incidence-nonabelian-torsion, boolean-incidence-sum)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness200 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (T1Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total))) ∧ (¬(T2Space ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(CompactSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(DiscreteTopology ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) ∧ (¬(Finite ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))) := ⟨factCEOLL5VMVWTA, factD5J4RX2B2IM3, fact3IOGH67NEENG, factMEZ6T4FO7MGP, factIRXUNH5O6RBX, factZT4YRSKGCOMB, fact4O442CMWWHSL, factVPDGLE64YOWH, factRHZAQZ2VX23L, factTYK4SQYMSPX6, factMTJ2IKFRNWGM, factSEUOM5VCUARF, factSYRFTPU5DBGM, fact6SUG3MLYACR4, fact7KAVGIRAW42F, factXRZQF2ABFLEQ, factTSCHGFTRWKPM, factKCXPO45HUJQN, factRJ46N63ROAW4, factDEIWB4VVMOFW, factPQ5MGWJD7CGR, factYDOWMVDM56ZD, factBFGRPMXMEAFK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises200 : Core.studyRow ((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) = (fun i ↦ (84016 : Nat).testBit i.val) :=
  Core.mk_realises 84016 (dec_false factCEOLL5VMVWTA) (dec_false factD5J4RX2B2IM3) (dec_false fact3IOGH67NEENG) (dec_false factMEZ6T4FO7MGP) (dec_true factIRXUNH5O6RBX) (dec_true factZT4YRSKGCOMB) (dec_false fact4O442CMWWHSL) (dec_false factVPDGLE64YOWH) (dec_false factRHZAQZ2VX23L) (dec_false factTYK4SQYMSPX6) (dec_false factMTJ2IKFRNWGM) (dec_true factSEUOM5VCUARF) (dec_false factSYRFTPU5DBGM) (dec_false fact6SUG3MLYACR4) (dec_true fact7KAVGIRAW42F) (dec_false factXRZQF2ABFLEQ) (dec_true factTSCHGFTRWKPM) (dec_false factKCXPO45HUJQN) (dec_false factRJ46N63ROAW4) (dec_false factDEIWB4VVMOFW) (dec_false factPQ5MGWJD7CGR) (dec_false factYDOWMVDM56ZD) (dec_false factBFGRPMXMEAFK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow200 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (84016 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)), inferInstance, factCUI6HJFKNL7O, realises200⟩
-- 00001100000110101000000: sum(sum(incidence-nonabelian-torsion, boolean-incidence-sum), one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness201 : (¬(TopologyByExample.RigidSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (TopologyByExample.TorsionHomeomorphismGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (TopologyByExample.OpenOrbitsSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (T1Space (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit))) ∧ (¬(T2Space (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (¬(CompactSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (¬(DiscreteTopology (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) ∧ (¬(Finite (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)))) := ⟨factSCUMCZVO3THE, factDDBMBSYSPGGH, factRMAG2FA6QXRM, factK2VHRX3ISZX7, factLBAHTPZAVIV3, factFJY47MH5HVR6, fact5XQYWHHUHUD6, factNHW2CWX4RJG3, factP3LNBVMZWGG4, factX6RA73VE55MS, factS5IUV4GRMSOB, factOPLXZI2XHCUN, fact34BX6AUXXNXN, factCGWNIEA2DQ2P, factSMII2FP4CGC6, factKR4PV526I24C, fact5QGJDQ2EECCY, factKWQXRF4SOPRP, factMQV25WNKVIUK, fact5CZJQNVH3GHY, factMOUYGSDNHPTQ, factR7MHCW44ZVBW, factAU4DP7BFWEMI⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises201 : Core.studyRow (((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)) = (fun i ↦ (88112 : Nat).testBit i.val) :=
  Core.mk_realises 88112 (dec_false factSCUMCZVO3THE) (dec_false factDDBMBSYSPGGH) (dec_false factRMAG2FA6QXRM) (dec_false factK2VHRX3ISZX7) (dec_true factLBAHTPZAVIV3) (dec_true factFJY47MH5HVR6) (dec_false fact5XQYWHHUHUD6) (dec_false factNHW2CWX4RJG3) (dec_false factP3LNBVMZWGG4) (dec_false factX6RA73VE55MS) (dec_false factS5IUV4GRMSOB) (dec_true factOPLXZI2XHCUN) (dec_true fact34BX6AUXXNXN) (dec_false factCGWNIEA2DQ2P) (dec_true factSMII2FP4CGC6) (dec_false factKR4PV526I24C) (dec_true fact5QGJDQ2EECCY) (dec_false factKWQXRF4SOPRP) (dec_false factMQV25WNKVIUK) (dec_false fact5CZJQNVH3GHY) (dec_false factMOUYGSDNHPTQ) (dec_false factR7MHCW44ZVBW) (dec_false factAU4DP7BFWEMI)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow201 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (88112 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) ⊕ (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ⊕ (Unit)), inferInstance, factJ4TCVMFJPVUT, realises201⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
