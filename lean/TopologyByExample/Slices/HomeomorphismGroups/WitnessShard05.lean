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
public import TopologyByExample.Spaces.Brooms
import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DuncanSpace
import TopologyByExample.Spaces.PeriodicComponents
public import TopologyByExample.Spaces.PeriodicSpectrum
public import TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SparseGapGrid
public import TopologyByExample.Spaces.Sphere
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.BroomOrbits
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CombBroomArcs
import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CountableEndomorphisms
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
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupExamples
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
import TopologyByExample.Theorems.MultipleLimits
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSphereRP2
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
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
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated witness proof shard 05 for explicit study spaces.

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
private noncomputable abbrev spZAMSXR6D36IE := (TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)
private noncomputable abbrev spB6IIKHFTIHGG := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev spO5DVJDIID3GF := TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)
private noncomputable abbrev spEKWQIDHMKEQA := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)
private noncomputable abbrev spXLC64TCDFIUF := (TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)
private noncomputable abbrev spDAZ6T6A57PK2 := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1
private noncomputable abbrev spZWCRHOSBOPD5 := (Unit) ⊕ (Topology.WithUpper ℝ)
private theorem factT2GA5S54MSJ4 : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_stronglyTwoHomogeneous
private theorem factRHPS45AXKOVD : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  propLogicB6XQEAJICZUX _ _ _ Shared00.factBBYOC3E5WOK3 Shared00.factTTH5JFA3FRHK (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → ℕ)))
private theorem factILQEAFXLX3F7 : ¬(TopologyByExample.RigidSpace (spDAZ6T6A57PK2)) := TopologyByExample.PolishSpaces.sphere_not_rigid
private theorem factDF3UQWGUAM2H : ¬(TopologyByExample.TorsionHomeomorphismGroup (spDAZ6T6A57PK2)) := TopologyByExample.HomeoGroups.sphere_not_torsion
private theorem factSZPLXWFTCC2X : ¬(TopologyByExample.FiniteHomeomorphismGroup (spDAZ6T6A57PK2)) :=
  propLogicHSOW4744KAQM _ _ factDF3UQWGUAM2H (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (spDAZ6T6A57PK2)))
private theorem factLVLBALH3SVLA : CompactSpace (spDAZ6T6A57PK2) := TopologyByExample.Sphere.compactSpace
private theorem fact3CUNQ2CSLY6V : TopologicalSpace.MetrizableSpace (spDAZ6T6A57PK2) := TopologyByExample.Sphere.metrizableSpace
private theorem factMA3565CJYYIC : T2Space (spDAZ6T6A57PK2) :=
  propLogic2ONNXVYZFURY _ _ fact3CUNQ2CSLY6V (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (spDAZ6T6A57PK2)))
private theorem factXTNP7W7HY7WL : TopologyByExample.BihomogeneousSpace (spDAZ6T6A57PK2) := TopologyByExample.PolishSpaces.sphere_bihomogeneous
private theorem factVO23UFJMPULX : TopologyByExample.HomogeneousSpace (spDAZ6T6A57PK2) :=
  propLogic2ONNXVYZFURY _ _ factXTNP7W7HY7WL (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spDAZ6T6A57PK2)))
private theorem fact5WOZIKVNKWU6 : ¬(Finite (spDAZ6T6A57PK2)) := TopologyByExample.Sphere.not_finite
private theorem factUJONS4T7UHBP : ¬(TopologyByExample.CountableHomeomorphismGroup (spDAZ6T6A57PK2)) :=
  propLogicEORCPFT4ULHM _ _ _ _ _ factLVLBALH3SVLA factMA3565CJYYIC factVO23UFJMPULX fact5WOZIKVNKWU6 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-homogeneous-countable-homeo-implies-finite» (X := (spDAZ6T6A57PK2)))
private theorem factBHZS3CTHMIUB : ¬(TopologyByExample.AbelianHomeomorphismGroup (spDAZ6T6A57PK2)) :=
  propLogicNXLAYIACK4BU _ _ _ factXTNP7W7HY7WL factDF3UQWGUAM2H (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (spDAZ6T6A57PK2)))
private theorem factGFTPH5CGYHFS : TopologyByExample.CompactOpenHomeoGroup (spDAZ6T6A57PK2) :=
  propLogicB6XQEAJICZUX _ _ _ factLVLBALH3SVLA factMA3565CJYYIC (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (spDAZ6T6A57PK2)))
private theorem factVIYYXPFT6TP6 : TopologyByExample.StronglyTwoHomogeneousSpace (spDAZ6T6A57PK2) := TopologyByExample.HomeoGroups.sphere_stronglyTwoHomogeneous
private theorem fact5XRCRCFW6LPF : ¬(∃ o : LinearOrder (spDAZ6T6A57PK2), @OrderTopology (spDAZ6T6A57PK2) _ o.toPreorder) := TopologyByExample.CompactHausdorff.sphere_not_linearlyOrderable
private theorem fact62WJA2LFVZFB : ¬(DiscreteTopology (spDAZ6T6A57PK2)) :=
  propLogicHSOW4744KAQM _ _ fact5XRCRCFW6LPF (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (spDAZ6T6A57PK2)))
private theorem factSXJSBIS4YLZZ : ¬(TopologyByExample.UniquelyHomogeneousSpace (spDAZ6T6A57PK2)) :=
  propLogicTEYAXXKZ7HJ4 _ _ _ _ factLVLBALH3SVLA fact3CUNQ2CSLY6V fact62WJA2LFVZFB (fun _ _ _ ↦ «conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := (spDAZ6T6A57PK2)))
private theorem fact25C676OUATZB : TopologyByExample.FinitelyManyOrbitsSpace (spDAZ6T6A57PK2) :=
  propLogicOVQ5B3QYRHE2 _ _ factVO23UFJMPULX (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (spDAZ6T6A57PK2)))
private theorem factSQOTJAH34IAB : TopologyByExample.StronglyLocallyHomogeneousSpace (spDAZ6T6A57PK2) := TopologyByExample.HomeoGroups.sphere_slh
private theorem factJ6JARCEFRY7A : TopologyByExample.OpenOrbitsSpace (spDAZ6T6A57PK2) :=
  propLogicOVQ5B3QYRHE2 _ _ factSQOTJAH34IAB (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (spDAZ6T6A57PK2)))
private theorem factMXY3KDMXVJ5J : ¬(TopologyByExample.HomeomorphismFixedPointProperty (spDAZ6T6A57PK2)) := TopologyByExample.HomeoGroups.sphere_not_hfpp
private theorem factN6FQFOTC5W5C : TopologyByExample.CountableDenseHomogeneousSpace (spDAZ6T6A57PK2) := TopologyByExample.PolishSpaces.sphere_countableDenseHomogeneous
private theorem factEU57CLE27V4M : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spDAZ6T6A57PK2)) := TopologyByExample.PolishSpaces.sphere_not_admitsTopologicalGroupStructure
private theorem factHYL4TS2PD3R7 : T1Space (spDAZ6T6A57PK2) :=
  propLogicOVQ5B3QYRHE2 _ _ factMA3565CJYYIC (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (spDAZ6T6A57PK2)))
private theorem factVLPAK6BAPRSU : TopologyByExample.PathPreconnectedSpace (spDAZ6T6A57PK2) := TopologyByExample.Sphere.pathPreconnectedSpace
private theorem factTFDWUWKYC2IF : PreconnectedSpace (spDAZ6T6A57PK2) :=
  propLogicOVQ5B3QYRHE2 _ _ factVLPAK6BAPRSU (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (spDAZ6T6A57PK2)))
private theorem factUT65C33GL4JN : TopologyByExample.CWComplexSpace (spDAZ6T6A57PK2) := TopologyByExample.CWManifolds.sphere_cwComplexSpace
private theorem fact4CGXCNGJT26C : TopologicalSpace.SeparableSpace (spDAZ6T6A57PK2) :=
  propLogicIRMZMUXRMMDI _ _ _ factUT65C33GL4JN factLVLBALH3SVLA (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (spDAZ6T6A57PK2)))
private theorem factPEABRB7YPSPL : T0Space (spDAZ6T6A57PK2) :=
  propLogicIRMZMUXRMMDI _ _ _ fact4CGXCNGJT26C factN6FQFOTC5W5C (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (spDAZ6T6A57PK2)))
private theorem factB75GWCR52KUL : TopologyByExample.RigidSpace Prop := TopologyByExample.HomeoGroups.sierpinski_rigid
private theorem factUWZPICPEFPGP : TopologyByExample.FiniteHomeomorphismGroup Prop :=
  propLogic2ONNXVYZFURY _ _ Shared00.factSTSGGNFX7QDY (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Prop)))
private theorem factE76WWFJJOGE4 : TopologyByExample.CountableEndomorphisms Prop :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factSTSGGNFX7QDY (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (Prop)))
private theorem fact6GDMMFDNESR7 : TopologyByExample.CountableHomeomorphismGroup Prop :=
  propLogic2ONNXVYZFURY _ _ factE76WWFJJOGE4 (fun _ ↦ «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X := (Prop)))
private theorem factYN2GNAL532RP : TopologyByExample.AbelianHomeomorphismGroup Prop :=
  propLogicOVQ5B3QYRHE2 _ _ factB75GWCR52KUL (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Prop)))
private theorem fact6CFZNOCNBKAN : TopologyByExample.TorsionHomeomorphismGroup Prop :=
  propLogic2ONNXVYZFURY _ _ factUWZPICPEFPGP (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Prop)))
private theorem factDS7XIITAPZS7 : TopologyByExample.CompactOpenHomeoGroup Prop :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factSTSGGNFX7QDY (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (Prop)))
private theorem factZSA3HE55PLSN : ¬(TopologyByExample.HomogeneousSpace Prop) :=
  propLogic4UB2S7LKD7V7 _ _ _ Shared00.factVPTWNRAD73TK Shared00.factPMOIWSQCAUFM (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (Prop)))
private theorem factDXYC245C5EPT : ¬(TopologyByExample.BihomogeneousSpace Prop) :=
  propLogicNXLAYIACK4BU _ _ _ Shared00.factZ2JRGUGOX6HL Shared00.factFZUQTQTVCIBE (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (Prop)))
private theorem factLATXZXZSEMB5 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace Prop) :=
  propLogicBTI3WTX5LYSO _ _ factDXYC245C5EPT (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Prop)))
private theorem factIEWRV2NKMAQF : ¬(TopologyByExample.UniquelyHomogeneousSpace Prop) :=
  propLogicBTI3WTX5LYSO _ _ factZSA3HE55PLSN (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Prop)))
private theorem factVVWO2PLXBAO2 : ¬(TopologyByExample.OpenOrbitsSpace Prop) :=
  propLogic5WFBFOOQH3TN _ _ Shared00.factFTGRCUCDQOWD (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (Prop)))
private theorem factP43O4JUL4STO : TopologyByExample.HomeomorphismFixedPointProperty Prop :=
  propLogic2ONNXVYZFURY _ _ Shared00.factFTGRCUCDQOWD (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (Prop)))
private theorem factLIQCUXW3QU2U : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace Prop) :=
  propLogicBTI3WTX5LYSO _ _ factVVWO2PLXBAO2 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Prop)))
private theorem factTEXDZLMHU5XQ : ¬(TopologyByExample.CountableDenseHomogeneousSpace Prop) :=
  propLogicIILMPSK7RW6E _ _ _ Shared00.factYNCD7Y6GXI36 Shared00.factPMOIWSQCAUFM (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Prop)) (h2 := h2))
private theorem factTFSZV4WHF4RG : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Prop) :=
  propLogicNXLAYIACK4BU _ _ _ Shared00.factZ2JRGUGOX6HL Shared00.factHTMDBATKG7RS (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionRVDD6VCF7EWP : Nontrivial Prop := by
  have h62 : Nontrivial Prop := inferInstance
  exact h62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5OMHYXXV3FMG : Nonempty Unit := by
  have h64 : Nonempty Unit := inferInstance
  exact h64
private theorem factWL6ILMNH75ZH : TopologyByExample.RigidSpace ((Prop) ⊕ (Unit)) :=
  have _h63 : Nontrivial Prop := conditionRVDD6VCF7EWP
  have _h65 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicUKSGNBKOZKUA _ _ _ _ _ _ _ _ _ _ _ Shared00.factV2SEGZ6QNXF5 Shared00.fact6RO6MRN2JPXT factB75GWCR52KUL Shared00.factXADWT2GUID4E («conditional_rule.sum-connected-td-symmetry» (X := (Prop)) (Y := (Unit)))
private theorem factTHUOEJF5ICX4 : TopologyByExample.FiniteHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h68 : Nontrivial Prop := conditionRVDD6VCF7EWP
  have _h69 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicM3MIXGG7JEVT _ _ _ _ _ Shared00.factV2SEGZ6QNXF5 Shared00.fact6RO6MRN2JPXT factUWZPICPEFPGP Shared00.factMRLWKAAAPLYF («conditional_rule.sum-ctd-finite-homeo» (X := (Prop)) (Y := (Unit)))
private theorem factLAAXTFFH6AUY : TopologyByExample.CountableHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h72 : Nontrivial Prop := conditionRVDD6VCF7EWP
  have _h73 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicM3MIXGG7JEVT _ _ _ _ _ Shared00.factV2SEGZ6QNXF5 Shared00.fact6RO6MRN2JPXT fact6GDMMFDNESR7 Shared00.factKLZ5NKU754W7 («conditional_rule.sum-ctd-countable-homeo» (X := (Prop)) (Y := (Unit)))
private theorem fact3FIXDSHI7HW4 : TopologyByExample.AbelianHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h76 : Nontrivial Prop := conditionRVDD6VCF7EWP
  have _h77 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicKVLQAL5UGSQ3 _ _ _ _ _ Shared00.factV2SEGZ6QNXF5 Shared00.fact6RO6MRN2JPXT factYN2GNAL532RP Shared00.fact3I7WSCRIXY7S («conditional_rule.sum-ctd-abelian-homeo» (X := (Prop)) (Y := (Unit)))
private theorem factV5YXYAS3SXQS : TopologyByExample.TorsionHomeomorphismGroup ((Prop) ⊕ (Unit)) :=
  have _h80 : Nontrivial Prop := conditionRVDD6VCF7EWP
  have _h81 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicM3MIXGG7JEVT _ _ _ _ _ Shared00.factV2SEGZ6QNXF5 Shared00.fact6RO6MRN2JPXT fact6CFZNOCNBKAN Shared00.factYWKN43VUY37S («conditional_rule.sum-ctd-torsion-homeo» (X := (Prop)) (Y := (Unit)))
private theorem factL5HLGQ4SPW5K : TopologyByExample.CompactOpenHomeoGroup ((Prop) ⊕ (Unit)) :=
  have _h84 : Nontrivial Prop := conditionRVDD6VCF7EWP
  have _h85 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicKVLQAL5UGSQ3 _ _ _ _ _ Shared00.factV2SEGZ6QNXF5 Shared00.fact6RO6MRN2JPXT factDS7XIITAPZS7 Shared00.fact6KX7BNVQRFFG («conditional_rule.sum-ctd-compact-open» (X := (Prop)) (Y := (Unit)))
private theorem factR7FF3RAZGC2V : ¬(TopologyByExample.HomogeneousSpace ((Prop) ⊕ (Unit))) :=
  have _h88 : Nontrivial Prop := conditionRVDD6VCF7EWP
  have _h89 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared00.factV2SEGZ6QNXF5 Shared00.fact6RO6MRN2JPXT («conditional_rule.sum-connected-td-symmetry» (X := (Prop)) (Y := (Unit)))
private theorem factO2ZSVXGVTM6T : T0Space ((Prop) ⊕ (Unit)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factZ2JRGUGOX6HL Shared00.fact4D5NKS2MQEVE («conditional_rule.sum-t0» (X := (Prop)) (Y := (Unit)))
private theorem factYU7Y3UYFHJVM : ¬(T1Space ((Prop) ⊕ (Unit))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factFZUQTQTVCIBE («conditional_rule.sum-t1» (X := (Prop)) (Y := (Unit)))
private theorem factMYLBH54IVLG4 : ¬(TopologyByExample.BihomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogicNXLAYIACK4BU _ _ _ factO2ZSVXGVTM6T factYU7Y3UYFHJVM (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := ((Prop) ⊕ (Unit))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionFDZYILKKAJAM : Nonempty Prop := by
  have h99 : Nonempty Prop := inferInstance
  exact h99
private theorem factDDSFLISPJDUW : ¬(PreconnectedSpace ((Prop) ⊕ (Unit))) :=
  have _h100 : Nonempty Prop := conditionFDZYILKKAJAM
  have _h101 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Prop)) (Y := (Unit)))
private theorem factMXTRGRNNP2QK : ¬(TotallySeparatedSpace Prop) :=
  propLogicBTI3WTX5LYSO _ _ Shared00.factHTMDBATKG7RS (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
private theorem factYVLTWCTV26YA : ¬(TotallySeparatedSpace ((Prop) ⊕ (Unit))) :=
  propLogic6X4LPGK4BAIJ _ _ _ factMXTRGRNNP2QK («conditional_rule.sum-totally-separated» (X := (Prop)) (Y := (Unit)))
private theorem factCBISLUTY25CQ : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogicYFONIEFLNX4A _ _ _ factDDSFLISPJDUW factYVLTWCTV26YA (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Prop) ⊕ (Unit))) (h2 := h2))
private theorem factXBFUEITE4YWY : ¬(DiscreteTopology ((Prop) ⊕ (Unit))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factPMOIWSQCAUFM («conditional_rule.sum-discrete» (X := (Prop)) (Y := (Unit)))
private theorem factLKDF33NNZK57 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogicLWJE4IVQAAPA _ _ _ factDDSFLISPJDUW factXBFUEITE4YWY (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Prop) ⊕ (Unit))) (h2 := h2))
private theorem fact55Y2A6VEDRV3 : TopologyByExample.FinitelyManyOrbitsSpace ((Prop) ⊕ (Unit)) :=
  propLogicNA4FZDH3CX7X _ _ _ Shared00.factFQAMJXDNJTQR Shared00.factOLGLR5ZMB4EB (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Prop)) (Y := (Unit)))
private theorem factGU2NWZCBLMWM : ¬(TopologyByExample.OpenOrbitsSpace ((Prop) ⊕ (Unit))) :=
  propLogic6X4LPGK4BAIJ _ _ _ factVVWO2PLXBAO2 («conditional_rule.sum-open-orbits» (X := (Prop)) (Y := (Unit)))
private theorem factPKY74VEURWQC : TopologyByExample.HomeomorphismFixedPointProperty ((Prop) ⊕ (Unit)) :=
  have _h117 : Nontrivial Prop := conditionRVDD6VCF7EWP
  have _h118 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicV6SBFFCWOE6F _ _ _ _ Shared00.factV2SEGZ6QNXF5 Shared00.fact6RO6MRN2JPXT factP43O4JUL4STO («conditional_rule.sum-ctd-hfpp-left» (X := (Prop)) (Y := (Unit)))
private theorem factKRBSUENNMRJI : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic6X4LPGK4BAIJ _ _ _ factLIQCUXW3QU2U («conditional_rule.sum-strongly-locally-homogeneous» (X := (Prop)) (Y := (Unit)))
private theorem factS64JOFEAZBFQ : SecondCountableTopology Prop :=
  propLogic2ONNXVYZFURY _ _ Shared00.factSTSGGNFX7QDY (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
private theorem factHPFWH4OV625D : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((Prop) ⊕ (Unit))) :=
  propLogic2YTVE3ZYF765 _ _ _ _ _ _ _ factS64JOFEAZBFQ Shared00.factOKPNDP4FG3A3 Shared00.factVPTWNRAD73TK Shared00.factPMOIWSQCAUFM («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (Prop)) (Y := (Unit)))
private theorem factHT5OP26NYM7B : ¬(CompletelyRegularSpace ((Prop) ⊕ (Unit))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factKEIV222I7HGC («conditional_rule.sum-completely-regular» (X := (Prop)) (Y := (Unit)))
private theorem factHRQZZ7MELL4K : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Prop) ⊕ (Unit))) :=
  propLogicHSOW4744KAQM _ _ factHT5OP26NYM7B (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := ((Prop) ⊕ (Unit))))
private theorem factKYJZ6DB7XYK5 : ¬(T2Space ((Prop) ⊕ (Unit))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factHTMDBATKG7RS («conditional_rule.sum-t2» (X := (Prop)) (Y := (Unit)))
private theorem factILC2C4IR3ICF : CompactSpace ((Prop) ⊕ (Unit)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factUZIQASVHBG4V Shared00.factUWJ5QALIGAHT («conditional_rule.sum-compact» (X := (Prop)) (Y := (Unit)))
private theorem factGBCBQSZREXP5 : ¬(TopologicalSpace.MetrizableSpace ((Prop) ⊕ (Unit))) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact6YMMFVBHY2VP («conditional_rule.sum-metrizable» (X := (Prop)) (Y := (Unit)))
private theorem factBRSZJF6TDI6R : Finite Unit :=
  propLogicOVQ5B3QYRHE2 _ _ Shared00.factCQR7XACGEEDB (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
private theorem fact7VR4GVXTAO7C : Finite ((Prop) ⊕ (Unit)) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factSTSGGNFX7QDY factBRSZJF6TDI6R («conditional_rule.sum-finite» (X := (Prop)) (Y := (Unit)))
private theorem factZF4HQYDM3AHR : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := TopologyByExample.Spaces.SparseGapGrid.not_torsion
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factCRX7EVV2D3JS : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h142 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.finite-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)
  have h141 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := propLogicHSOW4744KAQM (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) factZF4HQYDM3AHR h142
  exact h141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factVTJPJFIFR7XR : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h143 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)
  have h140 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogicBTI3WTX5LYSO (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X) factCRX7EVV2D3JS h143
  exact h140
private theorem factRWNC6LTTTFAC : Countable TopologyByExample.Spaces.SparseGapGrid.X := inferInstance
private theorem factY4H5PQAI47RW : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := TopologyByExample.Spaces.SparseGapGrid.homogeneous
private theorem factS4HGE7SRDOT5 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := TopologyByExample.Spaces.SparseGapGrid.abelian
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factS2CZVGUKVLKS : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h146 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.homogeneous-abelian-homeo-implies-uniquely-homogeneous» (X := X) : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h145 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogicIRMZMUXRMMDI (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) factY4H5PQAI47RW factS4HGE7SRDOT5 h146
  exact h145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGBX5TINY3HH4 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := by
  have h147 : (Countable TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)
  have h144 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := propLogicB6XQEAJICZUX (Countable TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) factRWNC6LTTTFAC factS2CZVGUKVLKS h147
  exact h144
private theorem factHPEHFPDHRRYQ : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SparseGapGrid.X := TopologyByExample.Spaces.SparseGapGrid.compactOpen
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact2NG6QBIZTIH3 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h149 : (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)
  have h148 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogicYBXLQPAK6EFF (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) factS4HGE7SRDOT5 factZF4HQYDM3AHR h149
  exact h148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDXXK7OIW52EN : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h151 : (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h150 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogicBTI3WTX5LYSO (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact2NG6QBIZTIH3 h151
  exact h150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factBC2ONTTSKIWL : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h153 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h152 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogicOVQ5B3QYRHE2 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) factY4H5PQAI47RW h153
  exact h152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQIN4TDD2BTTI : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h155 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h154 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogic2ONNXVYZFURY (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) factY4H5PQAI47RW h155
  exact h154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact4YCVE4PI67EH : ¬(Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h158 : (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : Subsingleton TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := X) : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)
  have h157 : ¬(Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) := propLogicHSOW4744KAQM (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) factZF4HQYDM3AHR h158
  exact h157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factX32FVP6SIS7R : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h159 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X) → (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.SparseGapGrid.X)
  have h156 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X) := propLogicNDFIW4KYMVYV (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X) (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) factS2CZVGUKVLKS fact4YCVE4PI67EH h159
  exact h156
private theorem fact6W6V4YWJF2TI : T1Space TopologyByExample.Spaces.SparseGapGrid.X := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7AVJSRJM2FFP : T0Space TopologyByExample.Spaces.SparseGapGrid.X := by
  have h162 : (T1Space TopologyByExample.Spaces.SparseGapGrid.X) → (T0Space TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : T1Space TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space TopologyByExample.Spaces.SparseGapGrid.X)
  have h161 : T0Space TopologyByExample.Spaces.SparseGapGrid.X := propLogicOVQ5B3QYRHE2 (T0Space TopologyByExample.Spaces.SparseGapGrid.X) (T1Space TopologyByExample.Spaces.SparseGapGrid.X) fact6W6V4YWJF2TI h162
  exact h161
private theorem factAC6GSTZ7GAZ2 : ¬(CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := TopologyByExample.Spaces.SparseGapGrid.not_compact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factB4Z7SVS4KJ5X : ¬(Finite TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h165 : (Finite TopologyByExample.Spaces.SparseGapGrid.X) → (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : Finite TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.finite-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h164 : ¬(Finite TopologyByExample.Spaces.SparseGapGrid.X) := propLogicBTI3WTX5LYSO (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) (Finite TopologyByExample.Spaces.SparseGapGrid.X) factAC6GSTZ7GAZ2 h165
  exact h164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGJQ3DFSHUJGT : ¬(DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h166 : (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (Finite TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.discrete-abelian-homeo-implies-finite» (X := X) : Finite TopologyByExample.Spaces.SparseGapGrid.X)
  have h163 : ¬(DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) := propLogicYBXLQPAK6EFF (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) (Finite TopologyByExample.Spaces.SparseGapGrid.X) factS4HGE7SRDOT5 factB4Z7SVS4KJ5X h166
  exact h163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factU5UH43HD5RR5 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h167 : (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (T0Space TopologyByExample.Spaces.SparseGapGrid.X) → (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h2
    let : T0Space TopologyByExample.Spaces.SparseGapGrid.X := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X)
  have h160 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogicIJ26MKNSFQHJ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (T0Space TopologyByExample.Spaces.SparseGapGrid.X) factS4HGE7SRDOT5 fact7AVJSRJM2FFP factGJQ3DFSHUJGT h167
  exact h160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factAPQTJLLJNVXK : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h169 : (Countable TopologyByExample.Spaces.SparseGapGrid.X) → (¬(DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X)) → (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X))
  have h168 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogicIILMPSK7RW6E (Countable TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) factRWNC6LTTTFAC factGJQ3DFSHUJGT h169
  exact h168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factITC253AMBV7K : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h171 : (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h170 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X) := propLogicHSOW4744KAQM (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) fact2NG6QBIZTIH3 h171
  exact h170
private theorem fact2WNSJUGPBAEG : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Spaces.SparseGapGrid.X) := TopologyByExample.MultipleLimits.grid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factWVFKALT366BT : ¬(TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h174 : (TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.kc-implies-unique-sequential-limits» (X := X) : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h173 : ¬(TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogicHSOW4744KAQM (TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Spaces.SparseGapGrid.X) fact2WNSJUGPBAEG h174
  exact h173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUNFZCKP4QZAX : ¬(T2Space TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h175 : (T2Space TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : T2Space TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h172 : ¬(T2Space TopologyByExample.Spaces.SparseGapGrid.X) := propLogicBTI3WTX5LYSO (TopologyByExample.KCSpace TopologyByExample.Spaces.SparseGapGrid.X) (T2Space TopologyByExample.Spaces.SparseGapGrid.X) factWVFKALT366BT h175
  exact h172
private theorem factIVRRBQ4A4XD3 : PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X := TopologyByExample.Spaces.SparseGapGrid.hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZBG5MYK6HXB2 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h178 : (PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h177 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogic2ONNXVYZFURY (PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) factIVRRBQ4A4XD3 h178
  exact h177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factT2WXONV2PDCS : PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := by
  have h179 : (TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) → (PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h176 : PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X := propLogicOVQ5B3QYRHE2 (PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) factZBG5MYK6HXB2 h179
  exact h176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factJEMBQ7TEBUQE : ¬(ParacompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h182 : (ParacompactSpace TopologyByExample.Spaces.SparseGapGrid.X) → (PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X) → (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : ParacompactSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.paracompact-hyperconnected-implies-compact» (X := X) : CompactSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h181 : ¬(ParacompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogic4Y7JZ2XRXGXJ (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) (PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X) (ParacompactSpace TopologyByExample.Spaces.SparseGapGrid.X) factIVRRBQ4A4XD3 factAC6GSTZ7GAZ2 h182
  exact h181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6RDU7STVERZE : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h183 : (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X) → (ParacompactSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1
    let : TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    exact («conditional_rule.metrizable-implies-paracompact» (X := X) : ParacompactSpace TopologyByExample.Spaces.SparseGapGrid.X)
  have h180 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogicHSOW4744KAQM (TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X) (ParacompactSpace TopologyByExample.Spaces.SparseGapGrid.X) factJEMBQ7TEBUQE h183
  exact h180
private theorem factK23MWPZYSQWS : ¬(TopologyByExample.RigidSpace (spXLC64TCDFIUF)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.fact7AMDM4YOZFDW («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact6KCJZBWPUTV4 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spXLC64TCDFIUF)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factJ4ENNMWRIZNB («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem factMGHKTL5AMC7O : ¬(TopologyByExample.CountableHomeomorphismGroup (spXLC64TCDFIUF)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factT3ZWB44OM2BL («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem factKBSDRC6YM6C4 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spXLC64TCDFIUF)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factFNFY4O7QCT7F («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact32BIMXLAYDTY : ¬(TopologyByExample.TorsionHomeomorphismGroup (spXLC64TCDFIUF)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factJFCQLTX7VCLQ («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem factSGTFOMZB22NG : ¬(TopologyByExample.CompactOpenHomeoGroup (spXLC64TCDFIUF)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factP674HZ4WDDYT («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionLXWCIGMQ2LM5 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h197 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2V3MAKSIJR6X : Nonempty (ℕ → ℕ) := by
  have h199 : Nonempty (ℕ → ℕ) := inferInstance
  exact h199
private theorem factW2IUK2WZHTPX : ¬(TopologyByExample.HomogeneousSpace (spXLC64TCDFIUF)) :=
  have _h198 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  have _h200 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogic44ASQB3A7L6N _ _ _ _ _ _ _ _ _ _ _ Shared00.factOWQD2UW4V7ER Shared00.factV7XBV4C2KWCK («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem factXYFGAF764JIS : ¬(TopologyByExample.BihomogeneousSpace (spXLC64TCDFIUF)) :=
  propLogicHSOW4744KAQM _ _ factW2IUK2WZHTPX (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spXLC64TCDFIUF)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionNTKKHZOR5DM6 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h206 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h206
private theorem factWLGSJ4RDOEVA : ¬(PreconnectedSpace (spXLC64TCDFIUF)) :=
  have _h207 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  have _h208 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem factQKJO2Q5IKN6T : ¬(TotallySeparatedSpace (spXLC64TCDFIUF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factY42TUINYXXL3 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem factHFUJ3UFUVPYC : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spXLC64TCDFIUF)) :=
  propLogicYFONIEFLNX4A _ _ _ factWLGSJ4RDOEVA factQKJO2Q5IKN6T (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spXLC64TCDFIUF)) (h2 := h2))
private theorem factRE47TQIBRDA6 : ¬(DiscreteTopology (spXLC64TCDFIUF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factGSPCVKOYXBRA («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem factQW3FVJP4MENH : ¬(TopologyByExample.UniquelyHomogeneousSpace (spXLC64TCDFIUF)) :=
  propLogicLWJE4IVQAAPA _ _ _ factWLGSJ4RDOEVA factRE47TQIBRDA6 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spXLC64TCDFIUF)) (h2 := h2))
private theorem factGPXR6DWS2ZOY : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spXLC64TCDFIUF)) :=
  have _h218 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  have _h219 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicNBBD4STOB2LB _ _ _ _ Shared00.factOWQD2UW4V7ER Shared00.factV7XBV4C2KWCK Shared00.fact3N6SY4P5KWF6 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem factEKXBC2ZBS72U : ¬(TopologyByExample.OpenOrbitsSpace (spXLC64TCDFIUF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factVJ6VAE4Z6IGO («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem factRGLZL2UVGZL3 : TopologyByExample.HomeomorphismFixedPointProperty (spXLC64TCDFIUF) :=
  have _h224 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  have _h225 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicV6SBFFCWOE6F _ _ _ _ Shared00.factOWQD2UW4V7ER Shared00.factV7XBV4C2KWCK Shared00.factTF26X47AWI3S («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem fact3MIPXOQCVMD5 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spXLC64TCDFIUF)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factHO7QWCBHZ2VK («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem factF65G7EUEXBE4 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spXLC64TCDFIUF)) :=
  have _h230 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  have _h231 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  propLogicSFHNWZVB2X4U _ _ _ _ _ _ _ _ _ _ _ Shared00.fact3NJMOD33LRSJ Shared00.factS3AVZIU5ZFIB Shared00.factOWQD2UW4V7ER Shared00.factV7XBV4C2KWCK Shared00.factIOEO3TVNVT5J («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem factAH3B6RS4VCFX : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spXLC64TCDFIUF)) :=
  propLogicHSOW4744KAQM _ _ factXYFGAF764JIS (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spXLC64TCDFIUF)))
private theorem factZY7USS6AVPKU : T1Space (spXLC64TCDFIUF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factUQ752RRYFBVT Shared00.fact2BL7I3WPHVZ6 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem factKS2MWGHWFGZE : T2Space (spXLC64TCDFIUF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factGA2W32FWTYA4 Shared00.fact32SZLID7SGOF («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem factZKK2MG6ROLQW : ¬(CompactSpace (spXLC64TCDFIUF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factBA33FGCTH5EN («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem factRCWY6KMGH5MC : TopologicalSpace.MetrizableSpace (spXLC64TCDFIUF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factS64TRGGBJP6S Shared00.factQ4W7S2NVTA36 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem factWFG37JKXPEYK : ¬(Finite (spXLC64TCDFIUF)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factDOUOCIB5PEX5 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem factMULUKIMEOEVM : T0Space (spXLC64TCDFIUF) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact2MTBVXYC5KBK Shared00.factFEKHBV24A2NF («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → ℕ)))
private theorem factDKSO4ADCAPTF : ¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogicAQEP42RROULG _ _ _ Shared00.fact7AMDM4YOZFDW («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem factVKLJT7U6DDPB : ¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factJ4ENNMWRIZNB («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact73GGW4KOJW5B : ¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factT3ZWB44OM2BL («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem factKGTX5BOSTVR6 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factFNFY4O7QCT7F («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact444YWKHKESFQ : ¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factJFCQLTX7VCLQ («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem factRTITCKEFUW55 : ¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogicAQEP42RROULG _ _ _ Shared00.factP674HZ4WDDYT («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem factI3UFFKVAVLJU : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
private theorem factYER3PTL2AQTT : LocallyConnectedSpace Prop :=
  propLogicOVQ5B3QYRHE2 _ _ factI3UFFKVAVLJU (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
private theorem factP76PA4VCLKLV : LocallyConnectedSpace (ℕ × Prop) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.fact276S4DMEXZMQ factYER3PTL2AQTT (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h267 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h267
  have h266 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h267
    exact (inferInstance))
  exact h266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYOK65BJ6ZP6B : Nonempty (ℕ × Prop) := by
  have h268 : Nonempty ℕ := conditionA2PR2OKYK3HD
  let : Nonempty ℕ := h268
  have h269 : Nonempty Prop := conditionFDZYILKKAJAM
  let : Nonempty Prop := h269
  have h265 : Nonempty (ℕ × Prop) := inferInstance
  exact h265
private theorem factJKZ6BQMB77GJ : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  have _h264 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h270 : Nonempty (ℕ × Prop) := conditionYOK65BJ6ZP6B
  propLogicQWYIEXF7PNPU _ _ _ Shared00.factVKESGRVJNIVL factP76PA4VCLKLV («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem factGV7DYZSVMWUS : T0Space (ℕ × Prop) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.fact653MRF5ZY6ZJ Shared00.factZ2JRGUGOX6HL (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (Prop)))
private theorem fact5GJUJ6IUGQFS : T0Space ((ℕ → ℕ) ⊕ (ℕ × Prop)) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factFEKHBV24A2NF factGV7DYZSVMWUS («conditional_rule.sum-t0» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem factAZA4FM3F3ZZJ : ¬(T1Space (ℕ × Prop)) :=
  have _h279 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h280 : Nonempty Prop := conditionFDZYILKKAJAM
  propLogic7WTFSRG6QWBW _ _ _ Shared00.factFZUQTQTVCIBE («conditional_rule.product-t1» (X := (ℕ)) (Y := (Prop)))
private theorem factZZ2MFHSSIQDO : ¬(T1Space ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogicEORSNBC7IGRK _ _ _ factAZA4FM3F3ZZJ («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem factYWXFEIOLUAKH : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogicNXLAYIACK4BU _ _ _ fact5GJUJ6IUGQFS factZZ2MFHSSIQDO (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := ((ℕ → ℕ) ⊕ (ℕ × Prop))))
private theorem factEZRFMBKFAWO3 : ¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  have _h286 : Nonempty (ℕ → ℕ) := condition2V3MAKSIJR6X
  have _h287 : Nonempty (ℕ × Prop) := conditionYOK65BJ6ZP6B
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem factHQB3HNLNCYA7 : ¬(TotallySeparatedSpace (ℕ × Prop)) :=
  have _h291 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h292 : Nonempty Prop := conditionFDZYILKKAJAM
  propLogic7WTFSRG6QWBW _ _ _ factMXTRGRNNP2QK («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (Prop)))
private theorem fact4Q353W6I4CXC : ¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogicEORSNBC7IGRK _ _ _ factHQB3HNLNCYA7 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem factMQ354LIZTPVQ : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogicYFONIEFLNX4A _ _ _ factEZRFMBKFAWO3 fact4Q353W6I4CXC (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((ℕ → ℕ) ⊕ (ℕ × Prop))) (h2 := h2))
private theorem factFH3FDDKGEIOW : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factGSPCVKOYXBRA («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem factTG36T6FDTJQR : ¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogicLWJE4IVQAAPA _ _ _ factEZRFMBKFAWO3 factFH3FDDKGEIOW (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((ℕ → ℕ) ⊕ (ℕ × Prop))) (h2 := h2))
private theorem factR75PGZVF5CWI : TopologyByExample.FinitelyManyOrbitsSpace (ℕ × Prop) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.factMBKX3KC6WEL3 Shared00.factFQAMJXDNJTQR (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ)) (Y := (Prop)))
private theorem factHNXJXCVHQHA3 : TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factVHE5QULBVP2H factR75PGZVF5CWI (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem factHFELN5ZO7URX : TopologyByExample.ScatteredSpace (ℕ × Prop) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.factJY2G4VY62ZXB Shared00.factVPTWNRAD73TK (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (ℕ)) (Y := (Prop)))
private theorem factDLMGPYWBBWYY : ¬(DiscreteTopology (ℕ × Prop)) :=
  have _h309 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicAHLBXSEGHYIE _ _ Shared00.factPMOIWSQCAUFM («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (Prop)))
private theorem factKO66YENN6I6P : ¬(TopologyByExample.OpenOrbitsSpace (ℕ × Prop)) :=
  propLogic7P4VMALEVM6E _ _ _ factHFELN5ZO7URX factDLMGPYWBBWYY (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (ℕ × Prop)))
private theorem factB3YNXD7IGLOY : ¬(TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogicEORSNBC7IGRK _ _ _ factKO66YENN6I6P («conditional_rule.sum-open-orbits» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem factSCHQEDMBPEEW : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ × Prop)) :=
  have _h315 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h316 : Nonempty Prop := conditionFDZYILKKAJAM
  propLogicCWHGSQWQXRQ7 _ _ _ Shared00.factGFKFR5NLJZ3A («conditional_rule.product-hfpp-reflects» (X := (ℕ)) (Y := (Prop)))
private theorem factD3EQX4W6A4JJ : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic7W43GSPUHTQD _ _ _ Shared00.factU3N3TVTXNVRE factSCHQEDMBPEEW («conditional_rule.sum-hfpp-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem factE5FMNMBDFF36 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ × Prop)) :=
  propLogicBTI3WTX5LYSO _ _ factKO66YENN6I6P (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ × Prop)))
private theorem factRHWY3E5CGS3R : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogicEORSNBC7IGRK _ _ _ factE5FMNMBDFF36 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem factNM7EOCYQAIWR : SecondCountableTopology (ℕ × Prop) :=
  propLogicIRMZMUXRMMDI _ _ _ Shared00.factQKYQHGSQS6WJ factS64JOFEAZBFQ (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (Prop)))
private theorem fact4UJD2ZR6Y5TY : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic7N7EBELGY4PW _ _ _ _ _ _ _ Shared00.factKH3PD26I725J factNM7EOCYQAIWR factHFELN5ZO7URX factDLMGPYWBBWYY («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem factIRHHHP3IDUFH : ¬(CompletelyRegularSpace (ℕ × Prop)) :=
  have _h330 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h331 : Nonempty Prop := conditionFDZYILKKAJAM
  propLogic7WTFSRG6QWBW _ _ _ Shared00.factKEIV222I7HGC («conditional_rule.product-completely-regular» (X := (ℕ)) (Y := (Prop)))
private theorem factZXQFGISDECX3 : ¬(CompletelyRegularSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogicEORSNBC7IGRK _ _ _ factIRHHHP3IDUFH («conditional_rule.sum-completely-regular» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact5GMTYALKW4FE : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogicHSOW4744KAQM _ _ factZXQFGISDECX3 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := ((ℕ → ℕ) ⊕ (ℕ × Prop))))
private theorem factP4Y64PTXXENG : ¬(T2Space (ℕ × Prop)) :=
  have _h337 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h338 : Nonempty Prop := conditionFDZYILKKAJAM
  propLogic7WTFSRG6QWBW _ _ _ Shared00.factHTMDBATKG7RS («conditional_rule.product-t2» (X := (ℕ)) (Y := (Prop)))
private theorem factBWG5YQ5C3L5A : ¬(T2Space ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogicEORSNBC7IGRK _ _ _ factP4Y64PTXXENG («conditional_rule.sum-t2» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact2IAJTX7WW2D4 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factBA33FGCTH5EN («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem factEHJ6OPQOEDHC : ¬(TopologicalSpace.MetrizableSpace (ℕ × Prop)) :=
  have _h345 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h346 : Nonempty Prop := conditionFDZYILKKAJAM
  propLogic7WTFSRG6QWBW _ _ _ Shared00.fact6YMMFVBHY2VP («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (Prop)))
private theorem factIOPRKRCHXMX4 : ¬(TopologicalSpace.MetrizableSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogicEORSNBC7IGRK _ _ _ factEHJ6OPQOEDHC («conditional_rule.sum-metrizable» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem factMJJBYQUQCCH5 : ¬(Finite ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic6LDRQV7FJAA5 _ _ _ Shared00.factDOUOCIB5PEX5 («conditional_rule.sum-finite» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem factM45YZSLJSJMT : ¬(TopologyByExample.RigidSpace (spZWCRHOSBOPD5)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.fact4AC3UQ5EG2GO («conditional_rule.sum-not-rigid-clauses» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem factURIH37FY7JEY : ¬(TopologyByExample.FiniteHomeomorphismGroup (spZWCRHOSBOPD5)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factKOQPN7PS3MOW («conditional_rule.sum-finite-homeo-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem factT2JB6WPQLD4B : ¬(TopologyByExample.CountableHomeomorphismGroup (spZWCRHOSBOPD5)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factB7MHTXPUJAPV («conditional_rule.sum-countable-homeo-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem factMS5HZU7G2OGF : ¬(TopologyByExample.AbelianHomeomorphismGroup (spZWCRHOSBOPD5)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factDZS2KC7PTG32 («conditional_rule.sum-abelian-homeo-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem factYVMF2DKGWEYC : ¬(TopologyByExample.TorsionHomeomorphismGroup (spZWCRHOSBOPD5)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factIEYKZECLCKKP («conditional_rule.sum-torsion-homeo-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact4OOCEFQ6I6OA : ¬(TopologyByExample.CompactOpenHomeoGroup (spZWCRHOSBOPD5)) :=
  propLogicYVBQRYXDBRBZ _ _ _ Shared00.factV3E7NIRLOOMK («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionJ6VQUHOIVMWA : Nonempty (Topology.WithUpper ℝ) := by
  have h366 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h366
  have h367 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h366
    exact (inferInstance))
  let : Nonempty ℝ := h367
  have h365 : Nonempty (Topology.WithUpper ℝ) := (by
    let X := ℝ
    let h_nontrivial := h366
    let h_nonempty := h367
    exact (inferInstance))
  exact h365
private theorem factERP6PZS5VVAS : ¬(TopologyByExample.HomogeneousSpace (spZWCRHOSBOPD5)) :=
  have _h364 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h368 : Nonempty (Topology.WithUpper ℝ) := conditionJ6VQUHOIVMWA
  propLogic7BHHHPH6HATM _ _ _ _ _ Shared00.fact6RO6MRN2JPXT Shared00.factWVVGFL5PXPVO («conditional_rule.sum-mismatch-not-homogeneous» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact6QYKXJSGZWOM : T0Space (spZWCRHOSBOPD5) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.fact4D5NKS2MQEVE Shared00.factSLEYVMJ2QO3M («conditional_rule.sum-t0» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem factURY67MPL43YL : ¬(T1Space (spZWCRHOSBOPD5)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factCLEP74RWPPUK («conditional_rule.sum-t1» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact3CTWKHAI4KSY : ¬(TopologyByExample.BihomogeneousSpace (spZWCRHOSBOPD5)) :=
  propLogicNXLAYIACK4BU _ _ _ fact6QYKXJSGZWOM factURY67MPL43YL (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (spZWCRHOSBOPD5)))
private theorem factCE3G3OXZPHT5 : ¬(PreconnectedSpace (spZWCRHOSBOPD5)) :=
  have _h378 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h379 : Nonempty (Topology.WithUpper ℝ) := conditionJ6VQUHOIVMWA
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem factUVG7IG76ZKVJ : ¬(TotallySeparatedSpace (spZWCRHOSBOPD5)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factM2R5ZYTE6PKQ («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact4TEOLEGQCTGL : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spZWCRHOSBOPD5)) :=
  propLogicYFONIEFLNX4A _ _ _ factCE3G3OXZPHT5 factUVG7IG76ZKVJ (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spZWCRHOSBOPD5)) (h2 := h2))
private theorem factCFT6574M63PI : ¬(DiscreteTopology (spZWCRHOSBOPD5)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factAN5B66UYSJOE («conditional_rule.sum-discrete» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact26A7IKFCGSOI : ¬(TopologyByExample.UniquelyHomogeneousSpace (spZWCRHOSBOPD5)) :=
  propLogicLWJE4IVQAAPA _ _ _ factCE3G3OXZPHT5 factCFT6574M63PI (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spZWCRHOSBOPD5)) (h2 := h2))
private theorem factGYZLYGOBZYAV : TopologyByExample.FinitelyManyOrbitsSpace (spZWCRHOSBOPD5) :=
  propLogicZ5QG5UVBVFQI _ _ _ Shared00.factOLGLR5ZMB4EB Shared00.factEEEWST2QQGFR (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact2O5IHEN7ABWH : TopologyByExample.OpenOrbitsSpace (spZWCRHOSBOPD5) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factIQA5ETZ4WE6D Shared00.factU6CM7IEVFVL6 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem factVTNCZ7UHYUU4 : TopologyByExample.HomeomorphismFixedPointProperty (spZWCRHOSBOPD5) :=
  have _h393 : Nonempty Unit := condition5OMHYXXV3FMG
  have _h394 : Nonempty (Topology.WithUpper ℝ) := conditionJ6VQUHOIVMWA
  propLogicGY2CZYN4FBJT _ _ _ _ Shared00.fact56263QZYBQ4A Shared00.factVI2MFZXAHSYN Shared00.factMTAAV7QTESTO («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem factFYAB74WK3A5V : TopologyByExample.StronglyLocallyHomogeneousSpace (spZWCRHOSBOPD5) :=
  propLogicWZFWVUAVDWQS _ _ _ Shared00.factJ6SKHGAGWVHS Shared00.factWPCRQSQVQBHS («conditional_rule.sum-strongly-locally-homogeneous» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem factOJZBE3JPJAET : TopologicalSpace.SeparableSpace Unit :=
  propLogic2ONNXVYZFURY _ _ Shared00.factOKPNDP4FG3A3 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
private theorem factA2MYUIXRUACD : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spZWCRHOSBOPD5)) :=
  propLogicFZEAF3T62IOK _ _ _ _ _ _ _ _ _ _ _ _ _ factOJZBE3JPJAET Shared00.factXDOWYRJJGPNE Shared00.fact56263QZYBQ4A Shared00.factMTAAV7QTESTO Shared00.factIWY5P3HZGW6S («conditional_rule.sum-discrete-crowded-symmetry» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact5ZYJOSRXSZQP : ¬(CompletelyRegularSpace (spZWCRHOSBOPD5)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factEVIIXEJVXUS7 («conditional_rule.sum-completely-regular» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact3W6TYPYPCRB5 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spZWCRHOSBOPD5)) :=
  propLogicHSOW4744KAQM _ _ fact5ZYJOSRXSZQP (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spZWCRHOSBOPD5)))
private theorem factMZXANWWE7QRK : ¬(T2Space (spZWCRHOSBOPD5)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factGIUPSOBXGW37 («conditional_rule.sum-t2» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem factMENBOOKRN72O : ¬(CompactSpace (spZWCRHOSBOPD5)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factK7XUF7MAJSRG («conditional_rule.sum-compact» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem factQPPFZBFTR5JQ : ¬(TopologicalSpace.MetrizableSpace (spZWCRHOSBOPD5)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factOGFL34PCBGGL («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem factLDQNNUWO5XAA : ¬(Finite (spZWCRHOSBOPD5)) :=
  propLogicEORSNBC7IGRK _ _ _ Shared00.factBFT64GLKRB5G («conditional_rule.sum-finite» (X := (Unit)) (Y := (Topology.WithUpper ℝ)))
private theorem fact2JNVUNWXILRL : ¬(TopologyByExample.RigidSpace (spB6IIKHFTIHGG)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factFNETJB5N3XTA («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factDH674QPFTGF6 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spB6IIKHFTIHGG)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.fact3VS4X3HBHCRL («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factA6IVRGUZIQWW : ¬(TopologyByExample.CountableHomeomorphismGroup (spB6IIKHFTIHGG)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factW3AAS5KZAZNM («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factDQSISZKI2ERO : ¬(TopologyByExample.AbelianHomeomorphismGroup (spB6IIKHFTIHGG)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factIFF6RNNSGWHQ («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact5LNSLYEFDSAE : ¬(TopologyByExample.TorsionHomeomorphismGroup (spB6IIKHFTIHGG)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factOZ26GRK3SJN3 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionBLYAKANVLBQS : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h426 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h426
  have h427 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h426
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h427
  have h425 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h426
    let h_infinite := h427
    exact (inferInstance))
  exact h425
private theorem fact7DCAEBHZK6C2 : TopologyByExample.CompactOpenHomeoGroup (spB6IIKHFTIHGG) :=
  have _h428 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h429 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicJGQTOUFGTFC2 _ _ _ _ _ Shared00.fact2THHJDDUCC6Q Shared00.factSJLJEIMQ2AVQ Shared00.fact4SQWIXIYUABC Shared00.fact6ZK5UQVYNU3M («conditional_rule.sum-dn-compact-open» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factXV7UOYGLU7AB : ¬(TopologyByExample.HomogeneousSpace (spB6IIKHFTIHGG)) :=
  have _h432 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h433 : Nontrivial TopologyByExample.OpenRigidDendrite := conditionLXWCIGMQ2LM5
  propLogic2SRODWGQ4IPO _ _ _ _ _ _ _ _ _ _ _ Shared00.factXC5ZBSVKEHAS Shared00.factOWQD2UW4V7ER («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factGGWXI42EA4CG : ¬(TopologyByExample.BihomogeneousSpace (spB6IIKHFTIHGG)) :=
  propLogicHSOW4744KAQM _ _ factXV7UOYGLU7AB (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spB6IIKHFTIHGG)))
private theorem factS76YQTM3LPBP : ¬(PreconnectedSpace (spB6IIKHFTIHGG)) :=
  have _h439 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h440 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factXQK7LO26JZG5 : ¬(TotallySeparatedSpace (spB6IIKHFTIHGG)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factY42TUINYXXL3 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factTPXTMTAUQJSA : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spB6IIKHFTIHGG)) :=
  propLogicYFONIEFLNX4A _ _ _ factS76YQTM3LPBP factXQK7LO26JZG5 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spB6IIKHFTIHGG)) (h2 := h2))
private theorem factUHI4H6A5LWKK : ¬(DiscreteTopology (spB6IIKHFTIHGG)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factKQ7V5K6DEPVM («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factRJAMQYJ4VNQA : ¬(TopologyByExample.UniquelyHomogeneousSpace (spB6IIKHFTIHGG)) :=
  propLogicLWJE4IVQAAPA _ _ _ factS76YQTM3LPBP factUHI4H6A5LWKK (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spB6IIKHFTIHGG)) (h2 := h2))
private theorem factPRS2V2G46CYL : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spB6IIKHFTIHGG)) :=
  have _h450 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h451 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogic2I2UEC7WLPYO _ _ _ _ Shared00.fact2THHJDDUCC6Q Shared00.fact6ZK5UQVYNU3M Shared00.fact3N6SY4P5KWF6 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factHI2CXP3YQ2SA : ¬(TopologyByExample.OpenOrbitsSpace (spB6IIKHFTIHGG)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factVJ6VAE4Z6IGO («conditional_rule.sum-open-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact3NZWDQKKLCVV : TopologyByExample.HomeomorphismFixedPointProperty (spB6IIKHFTIHGG) :=
  have _h456 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  have _h457 : Nonempty TopologyByExample.OpenRigidDendrite := conditionNTKKHZOR5DM6
  propLogicGY2CZYN4FBJT _ _ _ _ Shared00.fact2THHJDDUCC6Q Shared00.factTF26X47AWI3S Shared00.fact6ZK5UQVYNU3M («conditional_rule.sum-dn-hfpp-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factKP7JKIIQKEST : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spB6IIKHFTIHGG)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factHO7QWCBHZ2VK («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factUEHBLXW54OUH : ¬(TopologicalSpace.SeparableSpace (spB6IIKHFTIHGG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factBWDGXWJ3PYCM («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factLJXZO3EJJQ5Q : TopologyByExample.CountableDenseHomogeneousSpace (spB6IIKHFTIHGG) :=
  propLogicCMPIRBUYC3IY _ _ factUEHBLXW54OUH (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spB6IIKHFTIHGG)) (h1 := h1))
private theorem factEPOMNCYLB2VK : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spB6IIKHFTIHGG)) :=
  propLogicHSOW4744KAQM _ _ factGGWXI42EA4CG (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spB6IIKHFTIHGG)))
private theorem factD2XBLGMM2VM6 : T1Space (spB6IIKHFTIHGG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factVHQ3Z4DNMRF2 Shared00.factUQ752RRYFBVT («conditional_rule.sum-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factTMECDPPR3LZK : T2Space (spB6IIKHFTIHGG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact3RSABESDTSZO Shared00.factGA2W32FWTYA4 («conditional_rule.sum-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact5JZNTCB2IGIF : ¬(CompactSpace (spB6IIKHFTIHGG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factFCS7NXTGJ35D («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact2643NV2KAVMV : TopologicalSpace.MetrizableSpace (spB6IIKHFTIHGG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factPGHOQJTX7H3C Shared00.factS64TRGGBJP6S («conditional_rule.sum-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact7G67QQ32PCMM : ¬(Finite (spB6IIKHFTIHGG)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factF7R3VDAWISQO («conditional_rule.sum-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem factIZZFSVHDD3UC : T0Space (spB6IIKHFTIHGG) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.factHG6SFC4PNP6K Shared00.fact2MTBVXYC5KBK («conditional_rule.sum-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact4V65XDUSHKHJ : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_rigid
private theorem factOJRP766TSCND : ¬(TopologyByExample.RigidSpace (spZAMSXR6D36IE)) :=
  propLogicNACS6WE5I6RT _ _ _ fact4V65XDUSHKHJ («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factYVEV2LJBM5ZC : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.HomeoGroups.BroomOrbits.closed_finitelyManyOrbits
private theorem factMMYQGR4I3M47 : ¬(LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.ClosedInfiniteBroom.not_locallyConnectedSpace
private theorem factXPAEYPCMNLP5 : ¬(LocallyPathConnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogicBTI3WTX5LYSO _ _ factMMYQGR4I3M47 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factWPC7E6QWFQPE : ¬(AlexandrovDiscrete TopologyByExample.ClosedInfiniteBroom) :=
  propLogicHSOW4744KAQM _ _ factXPAEYPCMNLP5 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factAA2CBHSUTMTK : ¬(Finite TopologyByExample.ClosedInfiniteBroom) :=
  propLogicBTI3WTX5LYSO _ _ factWPC7E6QWFQPE (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factCQANAIB4TW6U : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.ClosedInfiniteBroom) :=
  propLogic4UB2S7LKD7V7 _ _ _ factYVEV2LJBM5ZC factAA2CBHSUTMTK (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factUNFLZG4C2ME6 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spZAMSXR6D36IE)) :=
  propLogicNACS6WE5I6RT _ _ _ factCQANAIB4TW6U («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factICIP6GQJUVIF : TopologyByExample.ArcConnectedSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.arcConnectedSpace
private theorem factZVDO34I4QVV5 : ¬(DiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogicHSOW4744KAQM _ _ factMMYQGR4I3M47 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factYSNLRLS5BYJW : ¬(Subsingleton TopologyByExample.ClosedInfiniteBroom) :=
  propLogicBTI3WTX5LYSO _ _ factZVDO34I4QVV5 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factIC4VMYN7Z7V4 : ¬(Countable TopologyByExample.ClosedInfiniteBroom) :=
  propLogicYBXLQPAK6EFF _ _ _ factICIP6GQJUVIF factYSNLRLS5BYJW (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factESWUBJELXCTT : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ClosedInfiniteBroom) :=
  propLogic4UB2S7LKD7V7 _ _ _ factYVEV2LJBM5ZC factIC4VMYN7Z7V4 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factK7OWJJT5MNL6 : ¬(TopologyByExample.CountableHomeomorphismGroup (spZAMSXR6D36IE)) :=
  propLogicNACS6WE5I6RT _ _ _ factESWUBJELXCTT («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factZHKS5ZIT3E22 : ¬(TopologyByExample.AbelianHomeomorphismGroup (spZAMSXR6D36IE)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factIFF6RNNSGWHQ («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factZO3JSYDGUXPW : ¬(TopologyByExample.TorsionHomeomorphismGroup (spZAMSXR6D36IE)) :=
  propLogicJTINVRQPEKBV _ _ _ Shared00.factOZ26GRK3SJN3 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factZDOZIKVGMN5K : CompactSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.instCompactSpace
private theorem factAVRAQXS2WEOV : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.metrizableSpace
private theorem factLXTU4YO4MKLM : T2Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic2ONNXVYZFURY _ _ factAVRAQXS2WEOV (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factCYEXF5MV7KUQ : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ClosedInfiniteBroom :=
  propLogicB6XQEAJICZUX _ _ _ factZDOZIKVGMN5K factLXTU4YO4MKLM (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factBQNDML3J4S5F : TopologyByExample.FixedPointProperty TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_fixedPointProperty
private theorem factYHIAP5M4IVUB : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogicOVQ5B3QYRHE2 _ _ factBQNDML3J4S5F (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factWZGNVIWTAIWZ : T1Space TopologyByExample.ClosedInfiniteBroom :=
  propLogicOVQ5B3QYRHE2 _ _ factLXTU4YO4MKLM (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factLQPFYJF63EQU : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedInfiniteBroom) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factYHIAP5M4IVUB factWZGNVIWTAIWZ factYSNLRLS5BYJW (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem conditionYKFHGELXRAAE : Nonempty TopologyByExample.ClosedInfiniteBroom := by
  have h516 : Nonempty TopologyByExample.ClosedInfiniteBroom := inferInstance
  exact h516
private theorem factFPBNH3T4XUYI : TopologyByExample.CompactOpenHomeoGroup (spZAMSXR6D36IE) :=
  have _h517 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  have _h518 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  propLogicJGQTOUFGTFC2 _ _ _ _ _ Shared00.fact2THHJDDUCC6Q factCYEXF5MV7KUQ Shared00.factSJLJEIMQ2AVQ factLQPFYJF63EQU («conditional_rule.sum-nd-compact-open» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factZJJJ3KRH4SXU : ¬(TopologyByExample.HomogeneousSpace (spZAMSXR6D36IE)) :=
  have _h521 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  have _h522 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  propLogicTFPEMK7M3Q2Y _ _ _ factMMYQGR4I3M47 Shared00.factDZ3YHNADYTTM («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factDRDVW6ZJ3TSU : ¬(TopologyByExample.BihomogeneousSpace (spZAMSXR6D36IE)) :=
  propLogicHSOW4744KAQM _ _ factZJJJ3KRH4SXU (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spZAMSXR6D36IE)))
private theorem factVJE73QOH4ZGR : ¬(PreconnectedSpace (spZAMSXR6D36IE)) :=
  have _h528 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  have _h529 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact32SUBVMPEV37 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic35ABAMOZBBM3 _ _ _ factYHIAP5M4IVUB factZVDO34I4QVV5 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factH22CAYFCZAOK : ¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogicBTI3WTX5LYSO _ _ fact32SUBVMPEV37 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factYOVUYPZHQEBA : ¬(TotallySeparatedSpace (spZAMSXR6D36IE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factH22CAYFCZAOK («conditional_rule.sum-totally-separated» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factZWDC4OFDQBEZ : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spZAMSXR6D36IE)) :=
  propLogicYFONIEFLNX4A _ _ _ factVJE73QOH4ZGR factYOVUYPZHQEBA (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spZAMSXR6D36IE)) (h2 := h2))
private theorem fact7EV62WIZXKCR : ¬(DiscreteTopology (spZAMSXR6D36IE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factZVDO34I4QVV5 («conditional_rule.sum-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factHJPESTKYS6NH : ¬(TopologyByExample.UniquelyHomogeneousSpace (spZAMSXR6D36IE)) :=
  propLogicLWJE4IVQAAPA _ _ _ factVJE73QOH4ZGR fact7EV62WIZXKCR (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spZAMSXR6D36IE)) (h2 := h2))
private theorem factLIQUHYOKRIZM : TopologyByExample.FinitelyManyOrbitsSpace (spZAMSXR6D36IE) :=
  propLogicNA4FZDH3CX7X _ _ _ factYVEV2LJBM5ZC Shared00.fact5LD7LKUB3MHQ (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factKJMWZ7PFFGWL : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_homogeneous
private theorem fact5LBEJVD66ZA2 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogicCEAWPNL42FWE _ _ _ factYHIAP5M4IVUB factKJMWZ7PFFGWL (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factBNU5ULUUWMJO : ¬(TopologyByExample.OpenOrbitsSpace (spZAMSXR6D36IE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ fact5LBEJVD66ZA2 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factAMTH5WCRZWDU : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ClosedInfiniteBroom :=
  propLogic2ONNXVYZFURY _ _ factBQNDML3J4S5F (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factV3BBUMZCEAXO : TopologyByExample.HomeomorphismFixedPointProperty (spZAMSXR6D36IE) :=
  have _h551 : Nonempty TopologyByExample.ClosedInfiniteBroom := conditionYKFHGELXRAAE
  have _h552 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := conditionBLYAKANVLBQS
  propLogicGY2CZYN4FBJT _ _ _ _ Shared00.fact2THHJDDUCC6Q factAMTH5WCRZWDU factLQPFYJF63EQU («conditional_rule.sum-nd-hfpp-left» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factW4QBS45YARJ5 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogicBTI3WTX5LYSO _ _ fact5LBEJVD66ZA2 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem factFFAN6U3TYROF : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spZAMSXR6D36IE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factW4QBS45YARJ5 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factFSL6PUXTTB67 : ¬(TopologicalSpace.SeparableSpace (spZAMSXR6D36IE)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factBWDGXWJ3PYCM («conditional_rule.sum-separable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factNTBSTV2FNUEG : TopologyByExample.CountableDenseHomogeneousSpace (spZAMSXR6D36IE) :=
  propLogicCMPIRBUYC3IY _ _ factFSL6PUXTTB67 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (spZAMSXR6D36IE)) (h1 := h1))
private theorem fact6S3P2VQBWEAM : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spZAMSXR6D36IE)) :=
  propLogicHSOW4744KAQM _ _ factDRDVW6ZJ3TSU (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (spZAMSXR6D36IE)))
private theorem factHPUZVY4P6DL7 : T1Space (spZAMSXR6D36IE) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factWZGNVIWTAIWZ Shared00.factVHQ3Z4DNMRF2 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factRB76INFH77UE : T2Space (spZAMSXR6D36IE) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factLXTU4YO4MKLM Shared00.fact3RSABESDTSZO («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factU3XCNPLRO6D7 : ¬(CompactSpace (spZAMSXR6D36IE)) :=
  propLogicFV2LFWBCLOWO _ _ _ Shared00.factFCS7NXTGJ35D («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factGTW4AERTGGBT : TopologicalSpace.MetrizableSpace (spZAMSXR6D36IE) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factAVRAQXS2WEOV Shared00.factPGHOQJTX7H3C («conditional_rule.sum-metrizable» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factV3BEJHZH7A3U : ¬(Finite (spZAMSXR6D36IE)) :=
  propLogic6X4LPGK4BAIJ _ _ _ factAA2CBHSUTMTK («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem factKQZCIJCILZQK : T0Space TopologyByExample.ClosedInfiniteBroom :=
  propLogicOVQ5B3QYRHE2 _ _ factWZGNVIWTAIWZ (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ClosedInfiniteBroom)))
private theorem fact4ENGM2MOJJ3Q : T0Space (spZAMSXR6D36IE) :=
  propLogicEZ2KJRZJYXM4 _ _ _ factKQZCIJCILZQK Shared00.factHG6SFC4PNP6K («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedInfiniteBroom)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7RPWOGLGSJFR : ¬(TopologyByExample.RigidSpace (spO5DVJDIID3GF)) := by
  have h579 : ((TopologyByExample.RigidSpace (spO5DVJDIID3GF)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-rigid» (X := X) : (TopologyByExample.RigidSpace (spO5DVJDIID3GF)) ↔ (TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X))
  have h578 : ¬(TopologyByExample.RigidSpace (spO5DVJDIID3GF)) := propLogic65OWCPMFE6TS (TopologyByExample.RigidSpace (spO5DVJDIID3GF)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X) factVTJPJFIFR7XR h579
  exact h578
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTMNAXKVFNSCK : ¬(TopologyByExample.FiniteHomeomorphismGroup (spO5DVJDIID3GF)) := by
  have h581 : ((TopologyByExample.FiniteHomeomorphismGroup (spO5DVJDIID3GF)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-finite-homeo» (X := X) : (TopologyByExample.FiniteHomeomorphismGroup (spO5DVJDIID3GF)) ↔ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X))
  have h580 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spO5DVJDIID3GF)) := propLogic65OWCPMFE6TS (TopologyByExample.FiniteHomeomorphismGroup (spO5DVJDIID3GF)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) factCRX7EVV2D3JS h581
  exact h580
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factX742EQZBKL5K : TopologyByExample.CountableHomeomorphismGroup (spO5DVJDIID3GF) := by
  have h583 : ((TopologyByExample.CountableHomeomorphismGroup (spO5DVJDIID3GF)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-countable-homeo» (X := X) : (TopologyByExample.CountableHomeomorphismGroup (spO5DVJDIID3GF)) ↔ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X))
  have h582 : TopologyByExample.CountableHomeomorphismGroup (spO5DVJDIID3GF) := propLogicKYWSBY647C7G (TopologyByExample.CountableHomeomorphismGroup (spO5DVJDIID3GF)) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) factGBX5TINY3HH4 h583
  exact h582
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact3SITBPRDVRCL : TopologyByExample.AbelianHomeomorphismGroup (spO5DVJDIID3GF) := by
  have h585 : ((TopologyByExample.AbelianHomeomorphismGroup (spO5DVJDIID3GF)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-abelian-homeo» (X := X) : (TopologyByExample.AbelianHomeomorphismGroup (spO5DVJDIID3GF)) ↔ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X))
  have h584 : TopologyByExample.AbelianHomeomorphismGroup (spO5DVJDIID3GF) := propLogicKYWSBY647C7G (TopologyByExample.AbelianHomeomorphismGroup (spO5DVJDIID3GF)) (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) factS4HGE7SRDOT5 h585
  exact h584
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factD7S3RGKY24K6 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spO5DVJDIID3GF)) := by
  have h587 : ((TopologyByExample.TorsionHomeomorphismGroup (spO5DVJDIID3GF)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-torsion-homeo» (X := X) : (TopologyByExample.TorsionHomeomorphismGroup (spO5DVJDIID3GF)) ↔ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X))
  have h586 : ¬(TopologyByExample.TorsionHomeomorphismGroup (spO5DVJDIID3GF)) := propLogic65OWCPMFE6TS (TopologyByExample.TorsionHomeomorphismGroup (spO5DVJDIID3GF)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) factZF4HQYDM3AHR h587
  exact h586
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factETHIOQPLDFC4 : TopologyByExample.CompactOpenHomeoGroup (spO5DVJDIID3GF) := by
  have h589 : ((TopologyByExample.CompactOpenHomeoGroup (spO5DVJDIID3GF)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-compact-open-homeo-group» (X := X) : (TopologyByExample.CompactOpenHomeoGroup (spO5DVJDIID3GF)) ↔ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SparseGapGrid.X))
  have h588 : TopologyByExample.CompactOpenHomeoGroup (spO5DVJDIID3GF) := propLogicKYWSBY647C7G (TopologyByExample.CompactOpenHomeoGroup (spO5DVJDIID3GF)) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SparseGapGrid.X) factHPEHFPDHRRYQ h589
  exact h588
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDWJIEJSC3F4D : Countable (spO5DVJDIID3GF) := by
  have h593 : ((Countable (spO5DVJDIID3GF)) ↔ (Countable TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-countable» (X := X) : (Countable (spO5DVJDIID3GF)) ↔ (Countable TopologyByExample.Spaces.SparseGapGrid.X))
  have h592 : Countable (spO5DVJDIID3GF) := propLogicKYWSBY647C7G (Countable (spO5DVJDIID3GF)) (Countable TopologyByExample.Spaces.SparseGapGrid.X) factRWNC6LTTTFAC h593
  exact h592
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factSMUN6PE52YXA : BaireSpace (spO5DVJDIID3GF) := by
  have h595 : (((BaireSpace (spO5DVJDIID3GF)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-baire» (X := X) : ((BaireSpace (spO5DVJDIID3GF))))
  have h594 : BaireSpace (spO5DVJDIID3GF) := propLogicQ2XXCAEDUIB6 (BaireSpace (spO5DVJDIID3GF)) h595
  exact h594
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factLJEO5EGIFMWW : ¬(AlexandrovDiscrete TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h598 : (AlexandrovDiscrete TopologyByExample.Spaces.SparseGapGrid.X) → (T1Space TopologyByExample.Spaces.SparseGapGrid.X) → (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2
    let : AlexandrovDiscrete TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : T1Space TopologyByExample.Spaces.SparseGapGrid.X := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X)
  have h597 : ¬(AlexandrovDiscrete TopologyByExample.Spaces.SparseGapGrid.X) := propLogicT6Q6UI2ZKA6R (AlexandrovDiscrete TopologyByExample.Spaces.SparseGapGrid.X) (DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X) (T1Space TopologyByExample.Spaces.SparseGapGrid.X) fact6W6V4YWJF2TI factGJQ3DFSHUJGT h598
  exact h597
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact6WB7M5VN2H5M : ¬(AlexandrovDiscrete (spO5DVJDIID3GF)) := by
  have h599 : (((AlexandrovDiscrete (spO5DVJDIID3GF)) → (AlexandrovDiscrete TopologyByExample.Spaces.SparseGapGrid.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-alexandrov-reflection» (X := X) : ((AlexandrovDiscrete (spO5DVJDIID3GF)) → (AlexandrovDiscrete TopologyByExample.Spaces.SparseGapGrid.X)))
  have h596 : ¬(AlexandrovDiscrete (spO5DVJDIID3GF)) := propLogicFMFBO3QBI4TO (AlexandrovDiscrete (spO5DVJDIID3GF)) (AlexandrovDiscrete TopologyByExample.Spaces.SparseGapGrid.X) factLJEO5EGIFMWW h599
  exact h596
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIPRNM3V627FI : ¬(TopologyByExample.OpenOrbitsSpace (spO5DVJDIID3GF)) := by
  have h600 : (Countable (spO5DVJDIID3GF)) → (BaireSpace (spO5DVJDIID3GF)) → (TopologyByExample.OpenOrbitsSpace (spO5DVJDIID3GF)) → (AlexandrovDiscrete (spO5DVJDIID3GF)) := by
    clear * -
    let X : Type _ := spO5DVJDIID3GF
    intro h1 h2 h3
    let : Countable (spO5DVJDIID3GF) := h1
    let : BaireSpace (spO5DVJDIID3GF) := h2
    let : TopologyByExample.OpenOrbitsSpace (spO5DVJDIID3GF) := h3
    exact («conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X := X) : AlexandrovDiscrete (spO5DVJDIID3GF))
  have h591 : ¬(TopologyByExample.OpenOrbitsSpace (spO5DVJDIID3GF)) := propLogicIJYWD4CHIYP5 (AlexandrovDiscrete (spO5DVJDIID3GF)) (BaireSpace (spO5DVJDIID3GF)) (Countable (spO5DVJDIID3GF)) (TopologyByExample.OpenOrbitsSpace (spO5DVJDIID3GF)) factDWJIEJSC3F4D factSMUN6PE52YXA fact6WB7M5VN2H5M h600
  exact h591
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factAOGINEYJAKZW : ¬(TopologyByExample.HomogeneousSpace (spO5DVJDIID3GF)) := by
  have h601 : (TopologyByExample.HomogeneousSpace (spO5DVJDIID3GF)) → (TopologyByExample.OpenOrbitsSpace (spO5DVJDIID3GF)) := by
    clear * -
    let X : Type _ := spO5DVJDIID3GF
    intro h1
    let : TopologyByExample.HomogeneousSpace (spO5DVJDIID3GF) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (spO5DVJDIID3GF))
  have h590 : ¬(TopologyByExample.HomogeneousSpace (spO5DVJDIID3GF)) := propLogicHSOW4744KAQM (TopologyByExample.HomogeneousSpace (spO5DVJDIID3GF)) (TopologyByExample.OpenOrbitsSpace (spO5DVJDIID3GF)) factIPRNM3V627FI h601
  exact h590
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factYGDPSVQ6L5FT : ¬(TopologyByExample.BihomogeneousSpace (spO5DVJDIID3GF)) := by
  have h603 : (TopologyByExample.BihomogeneousSpace (spO5DVJDIID3GF)) → (TopologyByExample.AbelianHomeomorphismGroup (spO5DVJDIID3GF)) → (TopologyByExample.TorsionHomeomorphismGroup (spO5DVJDIID3GF)) := by
    clear * -
    let X : Type _ := spO5DVJDIID3GF
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (spO5DVJDIID3GF) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (spO5DVJDIID3GF) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (spO5DVJDIID3GF))
  have h602 : ¬(TopologyByExample.BihomogeneousSpace (spO5DVJDIID3GF)) := propLogicYBXLQPAK6EFF (TopologyByExample.AbelianHomeomorphismGroup (spO5DVJDIID3GF)) (TopologyByExample.BihomogeneousSpace (spO5DVJDIID3GF)) (TopologyByExample.TorsionHomeomorphismGroup (spO5DVJDIID3GF)) fact3SITBPRDVRCL factD7S3RGKY24K6 h603
  exact h602
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factIVRT74GV4TLA : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spO5DVJDIID3GF)) := by
  have h605 : (TopologyByExample.StronglyTwoHomogeneousSpace (spO5DVJDIID3GF)) → (TopologyByExample.BihomogeneousSpace (spO5DVJDIID3GF)) := by
    clear * -
    let X : Type _ := spO5DVJDIID3GF
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (spO5DVJDIID3GF) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (spO5DVJDIID3GF))
  have h604 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spO5DVJDIID3GF)) := propLogicBTI3WTX5LYSO (TopologyByExample.BihomogeneousSpace (spO5DVJDIID3GF)) (TopologyByExample.StronglyTwoHomogeneousSpace (spO5DVJDIID3GF)) factYGDPSVQ6L5FT h605
  exact h604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTQMLHVYU7FM5 : TopologyByExample.HomeomorphismFixedPointProperty (spO5DVJDIID3GF) := by
  have h608 : (((TopologyByExample.HomeomorphismFixedPointProperty (spO5DVJDIID3GF)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-hfpp» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (spO5DVJDIID3GF))))
  have h607 : TopologyByExample.HomeomorphismFixedPointProperty (spO5DVJDIID3GF) := propLogicQ2XXCAEDUIB6 (TopologyByExample.HomeomorphismFixedPointProperty (spO5DVJDIID3GF)) h608
  exact h607
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factDTX2KVDH6RUR : 3 ≤ Cardinal.mk (spO5DVJDIID3GF) := by
  have h611 : (((Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) ∨ (3 ≤ Cardinal.mk (spO5DVJDIID3GF))) ∧ ((4 ≤ Cardinal.mk (spO5DVJDIID3GF)) → (3 ≤ Cardinal.mk TopologyByExample.Spaces.SparseGapGrid.X)) ∧ ((3 ≤ Cardinal.mk TopologyByExample.Spaces.SparseGapGrid.X) → (4 ≤ Cardinal.mk (spO5DVJDIID3GF)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-small-cardinalities» (X := X) : ((Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) ∨ (3 ≤ Cardinal.mk (spO5DVJDIID3GF))) ∧ ((4 ≤ Cardinal.mk (spO5DVJDIID3GF)) → (3 ≤ Cardinal.mk TopologyByExample.Spaces.SparseGapGrid.X)) ∧ ((3 ≤ Cardinal.mk TopologyByExample.Spaces.SparseGapGrid.X) → (4 ≤ Cardinal.mk (spO5DVJDIID3GF))))
  have h610 : 3 ≤ Cardinal.mk (spO5DVJDIID3GF) := propLogicPDC2Q6XWE7MK (4 ≤ Cardinal.mk (spO5DVJDIID3GF)) (3 ≤ Cardinal.mk (spO5DVJDIID3GF)) (3 ≤ Cardinal.mk TopologyByExample.Spaces.SparseGapGrid.X) (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) fact4YCVE4PI67EH h611
  exact h610
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTHIXFAW4WVVP : ¬(Subsingleton (spO5DVJDIID3GF)) := by
  have h612 : (3 ≤ Cardinal.mk (spO5DVJDIID3GF)) → (¬(Subsingleton (spO5DVJDIID3GF))) := by
    clear * -
    let X : Type _ := spO5DVJDIID3GF
    intro h1
    exact («conditional_rule.at-least-three-points-implies-nontrivial» (X := X) (h1 := h1) : ¬(Subsingleton (spO5DVJDIID3GF)))
  have h609 : ¬(Subsingleton (spO5DVJDIID3GF)) := propLogic5WFBFOOQH3TN (3 ≤ Cardinal.mk (spO5DVJDIID3GF)) (Subsingleton (spO5DVJDIID3GF)) factDTX2KVDH6RUR h612
  exact h609
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact56ULRFIR6O25 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spO5DVJDIID3GF)) := by
  have h613 : (TopologyByExample.UniquelyHomogeneousSpace (spO5DVJDIID3GF)) → (TopologyByExample.HomeomorphismFixedPointProperty (spO5DVJDIID3GF)) → (Subsingleton (spO5DVJDIID3GF)) := by
    clear * -
    let X : Type _ := spO5DVJDIID3GF
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (spO5DVJDIID3GF) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (spO5DVJDIID3GF) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (spO5DVJDIID3GF))
  have h606 : ¬(TopologyByExample.UniquelyHomogeneousSpace (spO5DVJDIID3GF)) := propLogicCEAWPNL42FWE (TopologyByExample.HomeomorphismFixedPointProperty (spO5DVJDIID3GF)) (Subsingleton (spO5DVJDIID3GF)) (TopologyByExample.UniquelyHomogeneousSpace (spO5DVJDIID3GF)) factTQMLHVYU7FM5 factTHIXFAW4WVVP h613
  exact h606
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factKHYMA7ZURE37 : TopologyByExample.FinitelyManyOrbitsSpace (spO5DVJDIID3GF) := by
  have h615 : ((TopologyByExample.FinitelyManyOrbitsSpace (spO5DVJDIID3GF)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-finitely-many-orbits» (X := X) : (TopologyByExample.FinitelyManyOrbitsSpace (spO5DVJDIID3GF)) ↔ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X))
  have h614 : TopologyByExample.FinitelyManyOrbitsSpace (spO5DVJDIID3GF) := propLogicKYWSBY647C7G (TopologyByExample.FinitelyManyOrbitsSpace (spO5DVJDIID3GF)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) factBC2ONTTSKIWL h615
  exact h614
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factAJ6YWQPCTD44 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spO5DVJDIID3GF)) := by
  have h617 : (TopologyByExample.StronglyLocallyHomogeneousSpace (spO5DVJDIID3GF)) → (TopologyByExample.OpenOrbitsSpace (spO5DVJDIID3GF)) := by
    clear * -
    let X : Type _ := spO5DVJDIID3GF
    intro h1
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (spO5DVJDIID3GF) := h1
    exact («conditional_rule.slh-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (spO5DVJDIID3GF))
  have h616 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spO5DVJDIID3GF)) := propLogicBTI3WTX5LYSO (TopologyByExample.OpenOrbitsSpace (spO5DVJDIID3GF)) (TopologyByExample.StronglyLocallyHomogeneousSpace (spO5DVJDIID3GF)) factIPRNM3V627FI h617
  exact h616
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQJDHPAJXWCHA : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h622 : (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SparseGapGrid.X) → (T1Space TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) → (Finite TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2 h3
    let : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : T1Space TopologyByExample.Spaces.SparseGapGrid.X := h2
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X := h3
    exact («conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := X) : Finite TopologyByExample.Spaces.SparseGapGrid.X)
  have h621 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogicRPXJ56LLA5CL (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) (Finite TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SparseGapGrid.X) (T1Space TopologyByExample.Spaces.SparseGapGrid.X) fact6W6V4YWJF2TI factS4HGE7SRDOT5 factB4Z7SVS4KJ5X h622
  exact h621
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factGMF6INY5ZIMK : ¬(TopologyByExample.ScatteredSpace (spO5DVJDIID3GF)) := by
  have h623 : ((TopologyByExample.ScatteredSpace (spO5DVJDIID3GF)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-scattered» (X := X) : (TopologyByExample.ScatteredSpace (spO5DVJDIID3GF)) ↔ (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SparseGapGrid.X))
  have h620 : ¬(TopologyByExample.ScatteredSpace (spO5DVJDIID3GF)) := propLogic65OWCPMFE6TS (TopologyByExample.ScatteredSpace (spO5DVJDIID3GF)) (TopologyByExample.ScatteredSpace TopologyByExample.Spaces.SparseGapGrid.X) factQJDHPAJXWCHA h623
  exact h620
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factE5R44IT5YCFH : ¬(DiscreteTopology (spO5DVJDIID3GF)) := by
  have h624 : (DiscreteTopology (spO5DVJDIID3GF)) → (TopologyByExample.ScatteredSpace (spO5DVJDIID3GF)) := by
    clear * -
    let X : Type _ := spO5DVJDIID3GF
    intro h1
    let : DiscreteTopology (spO5DVJDIID3GF) := h1
    exact («conditional_rule.discrete-implies-scattered» (X := X) : TopologyByExample.ScatteredSpace (spO5DVJDIID3GF))
  have h619 : ¬(DiscreteTopology (spO5DVJDIID3GF)) := propLogicHSOW4744KAQM (DiscreteTopology (spO5DVJDIID3GF)) (TopologyByExample.ScatteredSpace (spO5DVJDIID3GF)) factGMF6INY5ZIMK h624
  exact h619
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUQIH5ZMAK32Y : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spO5DVJDIID3GF)) := by
  have h625 : (Countable (spO5DVJDIID3GF)) → (¬(DiscreteTopology (spO5DVJDIID3GF))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (spO5DVJDIID3GF))) := by
    clear * -
    let X : Type _ := spO5DVJDIID3GF
    intro h1 h2
    let : Countable (spO5DVJDIID3GF) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spO5DVJDIID3GF)))
  have h618 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (spO5DVJDIID3GF)) := propLogicIILMPSK7RW6E (Countable (spO5DVJDIID3GF)) (TopologyByExample.CountableDenseHomogeneousSpace (spO5DVJDIID3GF)) (DiscreteTopology (spO5DVJDIID3GF)) factDWJIEJSC3F4D factE5R44IT5YCFH h625
  exact h618
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factZUQXMYWTPTV4 : T0Space (spO5DVJDIID3GF) := by
  have h628 : ((T0Space (spO5DVJDIID3GF)) ↔ (T0Space TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-t0» (X := X) : (T0Space (spO5DVJDIID3GF)) ↔ (T0Space TopologyByExample.Spaces.SparseGapGrid.X))
  have h627 : T0Space (spO5DVJDIID3GF) := propLogicKYWSBY647C7G (T0Space (spO5DVJDIID3GF)) (T0Space TopologyByExample.Spaces.SparseGapGrid.X) fact7AVJSRJM2FFP h628
  exact h627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact442RS4WDCOWZ : ¬(TopologyByExample.SoberSpace TopologyByExample.Spaces.SparseGapGrid.X) := by
  have h632 : (PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X) → (T1Space TopologyByExample.Spaces.SparseGapGrid.X) → (TopologyByExample.SoberSpace TopologyByExample.Spaces.SparseGapGrid.X) → (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    intro h1 h2 h3
    let : PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X := h1
    let : T1Space TopologyByExample.Spaces.SparseGapGrid.X := h2
    let : TopologyByExample.SoberSpace TopologyByExample.Spaces.SparseGapGrid.X := h3
    exact («conditional_rule.hyperconnected-t1-sober-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.SparseGapGrid.X)
  have h631 : ¬(TopologyByExample.SoberSpace TopologyByExample.Spaces.SparseGapGrid.X) := propLogicFWRLLQ4LAOT4 (PreirreducibleSpace TopologyByExample.Spaces.SparseGapGrid.X) (TopologyByExample.SoberSpace TopologyByExample.Spaces.SparseGapGrid.X) (Subsingleton TopologyByExample.Spaces.SparseGapGrid.X) (T1Space TopologyByExample.Spaces.SparseGapGrid.X) factIVRRBQ4A4XD3 fact6W6V4YWJF2TI fact4YCVE4PI67EH h632
  exact h631
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factQITVVEBTTCRJ : ¬(TopologyByExample.SoberSpace (spO5DVJDIID3GF)) := by
  have h633 : ((TopologyByExample.SoberSpace (spO5DVJDIID3GF)) ↔ (TopologyByExample.SoberSpace TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-sober» (X := X) : (TopologyByExample.SoberSpace (spO5DVJDIID3GF)) ↔ (TopologyByExample.SoberSpace TopologyByExample.Spaces.SparseGapGrid.X))
  have h630 : ¬(TopologyByExample.SoberSpace (spO5DVJDIID3GF)) := propLogic65OWCPMFE6TS (TopologyByExample.SoberSpace (spO5DVJDIID3GF)) (TopologyByExample.SoberSpace TopologyByExample.Spaces.SparseGapGrid.X) fact442RS4WDCOWZ h633
  exact h630
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact55EZFBCONI6G : ¬(T2Space (spO5DVJDIID3GF)) := by
  have h634 : (T2Space (spO5DVJDIID3GF)) → (TopologyByExample.SoberSpace (spO5DVJDIID3GF)) := by
    clear * -
    let X : Type _ := spO5DVJDIID3GF
    intro h1
    let : T2Space (spO5DVJDIID3GF) := h1
    exact («conditional_rule.t2-implies-sober» (X := X) : TopologyByExample.SoberSpace (spO5DVJDIID3GF))
  have h629 : ¬(T2Space (spO5DVJDIID3GF)) := propLogicBTI3WTX5LYSO (TopologyByExample.SoberSpace (spO5DVJDIID3GF)) (T2Space (spO5DVJDIID3GF)) factQITVVEBTTCRJ h634
  exact h629
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factTH5RELLL5P2G : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spO5DVJDIID3GF)) := by
  have h635 : (T0Space (spO5DVJDIID3GF)) → (TopologyByExample.AdmitsTopologicalGroupStructure (spO5DVJDIID3GF)) → (T2Space (spO5DVJDIID3GF)) := by
    clear * -
    let X : Type _ := spO5DVJDIID3GF
    intro h1 h2
    let : T0Space (spO5DVJDIID3GF) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (spO5DVJDIID3GF) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (spO5DVJDIID3GF))
  have h626 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spO5DVJDIID3GF)) := propLogicNXLAYIACK4BU (TopologyByExample.AdmitsTopologicalGroupStructure (spO5DVJDIID3GF)) (T0Space (spO5DVJDIID3GF)) (T2Space (spO5DVJDIID3GF)) factZUQXMYWTPTV4 fact55EZFBCONI6G h635
  exact h626
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factRQYUM2BRO5A2 : ¬(Finite (spO5DVJDIID3GF)) := by
  have h638 : ((Finite (spO5DVJDIID3GF)) ↔ (Finite TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-finite» (X := X) : (Finite (spO5DVJDIID3GF)) ↔ (Finite TopologyByExample.Spaces.SparseGapGrid.X))
  have h637 : ¬(Finite (spO5DVJDIID3GF)) := propLogic65OWCPMFE6TS (Finite (spO5DVJDIID3GF)) (Finite TopologyByExample.Spaces.SparseGapGrid.X) factB4Z7SVS4KJ5X h638
  exact h637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factU6OF7FUYQQQE : ¬(T1Space (spO5DVJDIID3GF)) := by
  have h639 : (Countable (spO5DVJDIID3GF)) → (BaireSpace (spO5DVJDIID3GF)) → (T1Space (spO5DVJDIID3GF)) → (TopologyByExample.AbelianHomeomorphismGroup (spO5DVJDIID3GF)) → (Finite (spO5DVJDIID3GF)) := by
    clear * -
    let X : Type _ := spO5DVJDIID3GF
    intro h1 h2 h3 h4
    let : Countable (spO5DVJDIID3GF) := h1
    let : BaireSpace (spO5DVJDIID3GF) := h2
    let : T1Space (spO5DVJDIID3GF) := h3
    let : TopologyByExample.AbelianHomeomorphismGroup (spO5DVJDIID3GF) := h4
    exact («conditional_rule.countable-baire-t1-abelian-homeo-implies-finite» (X := X) : Finite (spO5DVJDIID3GF))
  have h636 : ¬(T1Space (spO5DVJDIID3GF)) := propLogicZEIZSHAUU2S2 (TopologyByExample.AbelianHomeomorphismGroup (spO5DVJDIID3GF)) (BaireSpace (spO5DVJDIID3GF)) (Countable (spO5DVJDIID3GF)) (Finite (spO5DVJDIID3GF)) (T1Space (spO5DVJDIID3GF)) factDWJIEJSC3F4D factSMUN6PE52YXA fact3SITBPRDVRCL factRQYUM2BRO5A2 h639
  exact h636
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factUQYS333GWYIL : ¬(CompactSpace (spO5DVJDIID3GF)) := by
  have h641 : ((CompactSpace (spO5DVJDIID3GF)) ↔ (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-compact» (X := X) : (CompactSpace (spO5DVJDIID3GF)) ↔ (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X))
  have h640 : ¬(CompactSpace (spO5DVJDIID3GF)) := propLogic65OWCPMFE6TS (CompactSpace (spO5DVJDIID3GF)) (CompactSpace TopologyByExample.Spaces.SparseGapGrid.X) factAC6GSTZ7GAZ2 h641
  exact h640
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factARUW5AKB5WXU : TopologyByExample.PathPreconnectedSpace (spO5DVJDIID3GF) := by
  have h644 : (((TopologyByExample.PathPreconnectedSpace (spO5DVJDIID3GF)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.SparseGapGrid.X
    exact («conditional_rule.closed-extension-path-connected» (X := X) : ((TopologyByExample.PathPreconnectedSpace (spO5DVJDIID3GF))))
  have h643 : TopologyByExample.PathPreconnectedSpace (spO5DVJDIID3GF) := propLogicQ2XXCAEDUIB6 (TopologyByExample.PathPreconnectedSpace (spO5DVJDIID3GF)) h644
  exact h643
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem factRV6XDKY3K2HQ : PreconnectedSpace (spO5DVJDIID3GF) := by
  have h645 : (TopologyByExample.PathPreconnectedSpace (spO5DVJDIID3GF)) → (PreconnectedSpace (spO5DVJDIID3GF)) := by
    clear * -
    let X : Type _ := spO5DVJDIID3GF
    intro h1
    let : TopologyByExample.PathPreconnectedSpace (spO5DVJDIID3GF) := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace (spO5DVJDIID3GF))
  have h642 : PreconnectedSpace (spO5DVJDIID3GF) := propLogicOVQ5B3QYRHE2 (PreconnectedSpace (spO5DVJDIID3GF)) (TopologyByExample.PathPreconnectedSpace (spO5DVJDIID3GF)) factARUW5AKB5WXU h645
  exact h642
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact7MDQDG4WEI5V : ¬(TopologicalSpace.MetrizableSpace (spO5DVJDIID3GF)) := by
  have h647 : (TopologicalSpace.MetrizableSpace (spO5DVJDIID3GF)) → (T2Space (spO5DVJDIID3GF)) := by
    clear * -
    let X : Type _ := spO5DVJDIID3GF
    intro h1
    let : TopologicalSpace.MetrizableSpace (spO5DVJDIID3GF) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (spO5DVJDIID3GF))
  have h646 : ¬(TopologicalSpace.MetrizableSpace (spO5DVJDIID3GF)) := propLogicHSOW4744KAQM (TopologicalSpace.MetrizableSpace (spO5DVJDIID3GF)) (T2Space (spO5DVJDIID3GF)) fact55EZFBCONI6G h647
  exact h646
private theorem factU6UBTOSNFIYX : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogicBTI3WTX5LYSO _ _ Shared00.factANZ7ISNLWEWF (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
private theorem factLLFN7LGYRH56 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogicHSOW4744KAQM _ _ factU6UBTOSNFIYX (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
private theorem fact36ARO75S72D6 : ¬(PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogicNDFIW4KYMVYV _ _ _ Shared00.fact3XJRNCB7X3CL factU6UBTOSNFIYX (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
private theorem factBAPPCNSS43N3 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogicYFONIEFLNX4A _ _ _ fact36ARO75S72D6 Shared00.factSGSWLF2DLM72 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (h2 := h2))
private theorem fact32QAMRORDQDH : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogicBTI3WTX5LYSO _ _ factU6UBTOSNFIYX (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
private theorem fact6F5BS7O3OUYJ : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
  propLogicCMPIRBUYC3IY _ _ Shared00.fact3QYG2VNCWAFR (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (h1 := h1))
private theorem factO2LVGSSUZ4HC : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
  propLogicNXLAYIACK4BU _ _ _ Shared00.fact4HZT25GQMDCV Shared00.factBMILTHRFSD2M (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)))
private theorem factRJM2VBQBSRDW : ¬(TopologyByExample.RigidSpace (spEKWQIDHMKEQA)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factUNL7SH7CXXZM («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem factO45K3CT4ZFS5 : ¬(TopologyByExample.FiniteHomeomorphismGroup (spEKWQIDHMKEQA)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factJWEYFAX4M4VB («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem factXPKSC43LQ3VB : ¬(TopologyByExample.CountableHomeomorphismGroup (spEKWQIDHMKEQA)) :=
  propLogicNACS6WE5I6RT _ _ _ Shared00.factLLJUB7C64K6Q («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition67NT4QFLXTCF : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := by
  have h669 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := TopologyByExample.Spaces.Incidence.Periodic.System.inhabitedSum TopologyByExample.Spaces.Incidence.Periodic.spectrum
  exact h669
private theorem factR76TZ66TPFCC : TopologyByExample.AbelianHomeomorphismGroup (spEKWQIDHMKEQA) :=
  have _h670 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := condition67NT4QFLXTCF
  have _h671 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicJGQTOUFGTFC2 _ _ _ _ _ Shared00.fact56263QZYBQ4A Shared00.factBSS7UQKQBHIL Shared00.fact3I7WSCRIXY7S Shared00.factFVYPX46OYSI4 («conditional_rule.sum-nd-abelian-homeo» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem factNI5ASTOWO4IV : TopologyByExample.TorsionHomeomorphismGroup (spEKWQIDHMKEQA) :=
  have _h674 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := condition67NT4QFLXTCF
  have _h675 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicGBWBT2LMWUJE _ _ _ _ _ Shared00.fact56263QZYBQ4A Shared00.factMGJ33CSVCMOX Shared00.factYWKN43VUY37S Shared00.factFVYPX46OYSI4 («conditional_rule.sum-nd-torsion-homeo» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem fact2P5KCKC6M75P : TopologyByExample.CompactOpenHomeoGroup (spEKWQIDHMKEQA) :=
  have _h678 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := condition67NT4QFLXTCF
  have _h679 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicJGQTOUFGTFC2 _ _ _ _ _ Shared00.fact56263QZYBQ4A Shared00.factH3YDGOKDUN5R Shared00.fact6KX7BNVQRFFG Shared00.factFVYPX46OYSI4 («conditional_rule.sum-nd-compact-open» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem factQETQOF6EBSU7 : ¬(TopologyByExample.HomogeneousSpace (spEKWQIDHMKEQA)) :=
  have _h682 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := condition67NT4QFLXTCF
  have _h683 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicYKPW44Q5KJOU _ _ _ _ _ Shared00.factA4UHBKNU3NSK Shared00.fact6RO6MRN2JPXT («conditional_rule.sum-mismatch-not-homogeneous» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem factO6RC535Y56W6 : ¬(TopologyByExample.BihomogeneousSpace (spEKWQIDHMKEQA)) :=
  propLogicHSOW4744KAQM _ _ factQETQOF6EBSU7 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (spEKWQIDHMKEQA)))
private theorem factIFHQOTMU4RLB : ¬(PreconnectedSpace (spEKWQIDHMKEQA)) :=
  have _h689 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := condition67NT4QFLXTCF
  have _h690 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicR6E4PL2BOPDS _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem fact355OIZA2UV6Q : ¬(TotallySeparatedSpace (spEKWQIDHMKEQA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factSGSWLF2DLM72 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem factNKTXYIMV7VIA : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (spEKWQIDHMKEQA)) :=
  propLogicYFONIEFLNX4A _ _ _ factIFHQOTMU4RLB fact355OIZA2UV6Q (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (spEKWQIDHMKEQA)) (h2 := h2))
private theorem factXODDTESNQ7MS : ¬(DiscreteTopology (spEKWQIDHMKEQA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.fact53S7DRD7JJKK («conditional_rule.sum-discrete» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem factLTDSMY257F2W : ¬(TopologyByExample.UniquelyHomogeneousSpace (spEKWQIDHMKEQA)) :=
  propLogicLWJE4IVQAAPA _ _ _ factIFHQOTMU4RLB factXODDTESNQ7MS (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (spEKWQIDHMKEQA)) (h2 := h2))
private theorem factUFWFKTTKKBS5 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (spEKWQIDHMKEQA)) :=
  have _h700 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := condition67NT4QFLXTCF
  have _h701 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogic2I2UEC7WLPYO _ _ _ _ Shared00.fact56263QZYBQ4A Shared00.factFVYPX46OYSI4 Shared00.factANZ7ISNLWEWF («conditional_rule.sum-nd-finitely-many-orbits-left» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem factP3JPKRMYYJ6X : TopologyByExample.OpenOrbitsSpace (spEKWQIDHMKEQA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact3XJRNCB7X3CL Shared00.factIQA5ETZ4WE6D («conditional_rule.sum-open-orbits» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem factF7P4BDSBDS72 : TopologyByExample.HomeomorphismFixedPointProperty (spEKWQIDHMKEQA) :=
  have _h706 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := condition67NT4QFLXTCF
  have _h707 : Nonempty Unit := condition5OMHYXXV3FMG
  propLogicGY2CZYN4FBJT _ _ _ _ Shared00.fact56263QZYBQ4A Shared00.factVI2MFZXAHSYN Shared00.factFVYPX46OYSI4 («conditional_rule.sum-nd-hfpp-right» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem factLVDDA5FCPJ76 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (spEKWQIDHMKEQA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factKC6GB75ND7X6 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem factQDZPGZ7DVFPB : TopologyByExample.CountableDenseHomogeneousSpace (spEKWQIDHMKEQA) :=
  propLogicNA4FZDH3CX7X _ _ _ fact6F5BS7O3OUYJ Shared00.factMX2RCWVFLGQL (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem factZIFYXPIANMEO : ¬(CompletelyRegularSpace (spEKWQIDHMKEQA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factSMWKNVVGEVJL («conditional_rule.sum-completely-regular» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem factENIL3PVXL5BY : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (spEKWQIDHMKEQA)) :=
  propLogicHSOW4744KAQM _ _ factZIFYXPIANMEO (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (spEKWQIDHMKEQA)))
private theorem factBMJQZC6LOR7J : T1Space (spEKWQIDHMKEQA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact3AL74IFUBIJZ Shared00.factGXCD5IOTW6PQ («conditional_rule.sum-t1» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem factYUPGL34UI7BS : ¬(T2Space (spEKWQIDHMKEQA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factBMILTHRFSD2M («conditional_rule.sum-t2» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem factBWPRTSKJIMO5 : ¬(CompactSpace (spEKWQIDHMKEQA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factAF37O2K4XGOZ («conditional_rule.sum-compact» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem factNMJZKWLGC4JN : ¬(TopologicalSpace.MetrizableSpace (spEKWQIDHMKEQA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factIXWGUYETY36T («conditional_rule.sum-metrizable» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem factJHYMBW2ZCAE6 : ¬(Finite (spEKWQIDHMKEQA)) :=
  propLogic6X4LPGK4BAIJ _ _ _ Shared00.factMIOXP7UWLJMI («conditional_rule.sum-finite» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
private theorem fact5EKJEUNA7RQH : T0Space (spEKWQIDHMKEQA) :=
  propLogicEZ2KJRZJYXM4 _ _ _ Shared00.fact4HZT25GQMDCV Shared00.fact4D5NKS2MQEVE («conditional_rule.sum-t0» (X := (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) (Y := (Unit)))
-- 00000011101101111100100: baire-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(TopologyByExample.RigidSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → ℕ)) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ℕ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ)) ∧ (T1Space (ℕ → ℕ)) ∧ (T2Space (ℕ → ℕ)) ∧ (¬(CompactSpace (ℕ → ℕ))) ∧ (¬(PreconnectedSpace (ℕ → ℕ))) ∧ (TopologicalSpace.MetrizableSpace (ℕ → ℕ)) ∧ (¬(DiscreteTopology (ℕ → ℕ))) ∧ (¬(Finite (ℕ → ℕ))) := ⟨Shared00.fact7AMDM4YOZFDW, Shared00.factJ4ENNMWRIZNB, Shared00.factT3ZWB44OM2BL, Shared00.factFNFY4O7QCT7F, Shared00.factJFCQLTX7VCLQ, Shared00.factP674HZ4WDDYT, Shared00.factSPOOHTDKURAY, Shared00.fact6QLTETACSYGQ, factT2GA5S54MSJ4, Shared00.factP4C25VP3MT7I, Shared00.factVHE5QULBVP2H, Shared00.fact6QRCJBQEHPBU, Shared00.factU3N3TVTXNVRE, Shared00.factTTH5JFA3FRHK, factRHPS45AXKOVD, Shared00.factSKJD3FISHEVW, Shared00.fact2BL7I3WPHVZ6, Shared00.fact32SZLID7SGOF, Shared00.factBA33FGCTH5EN, Shared00.factCSCEZPFMP6G3, Shared00.factQ4W7S2NVTA36, Shared00.factGSPCVKOYXBRA, Shared00.factDOUOCIB5PEX5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow (ℕ → ℕ) = (fun i ↦ (1306048 : Nat).testBit i.val) :=
  Core.mk_realises 1306048 (dec_false Shared00.fact7AMDM4YOZFDW) (dec_false Shared00.factJ4ENNMWRIZNB) (dec_false Shared00.factT3ZWB44OM2BL) (dec_false Shared00.factFNFY4O7QCT7F) (dec_false Shared00.factJFCQLTX7VCLQ) (dec_false Shared00.factP674HZ4WDDYT) (dec_true Shared00.factSPOOHTDKURAY) (dec_true Shared00.fact6QLTETACSYGQ) (dec_true factT2GA5S54MSJ4) (dec_false Shared00.factP4C25VP3MT7I) (dec_true Shared00.factVHE5QULBVP2H) (dec_true Shared00.fact6QRCJBQEHPBU) (dec_false Shared00.factU3N3TVTXNVRE) (dec_true Shared00.factTTH5JFA3FRHK) (dec_true factRHPS45AXKOVD) (dec_true Shared00.factSKJD3FISHEVW) (dec_true Shared00.fact2BL7I3WPHVZ6) (dec_true Shared00.fact32SZLID7SGOF) (dec_false Shared00.factBA33FGCTH5EN) (dec_false Shared00.factCSCEZPFMP6G3) (dec_true Shared00.factQ4W7S2NVTA36) (dec_false Shared00.factGSPCVKOYXBRA) (dec_false Shared00.factDOUOCIB5PEX5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1306048 : Nat).testBit i.val) :=
  ⟨(ℕ → ℕ), inferInstance, Shared00.factFEKHBV24A2NF, realises5⟩
-- 00000111101101101111100: sphere
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness25 : (¬(TopologyByExample.RigidSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.HomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.BihomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.OpenOrbitsSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (T1Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (T2Space (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (CompactSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (PreconnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (TopologicalSpace.MetrizableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) ∧ (¬(DiscreteTopology (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) ∧ (¬(Finite (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))) := ⟨factILQEAFXLX3F7, factSZPLXWFTCC2X, factUJONS4T7UHBP, factBHZS3CTHMIUB, factDF3UQWGUAM2H, factGFTPH5CGYHFS, factVO23UFJMPULX, factXTNP7W7HY7WL, factVIYYXPFT6TP6, factSXJSBIS4YLZZ, fact25C676OUATZB, factJ6JARCEFRY7A, factMXY3KDMXVJ5J, factSQOTJAH34IAB, factN6FQFOTC5W5C, factEU57CLE27V4M, factHYL4TS2PD3R7, factMA3565CJYYIC, factLVLBALH3SVLA, factTFDWUWKYC2IF, fact3CUNQ2CSLY6V, fact62WJA2LFVZFB, fact5WOZIKVNKWU6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises25 : Core.studyRow (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) = (fun i ↦ (2059744 : Nat).testBit i.val) :=
  Core.mk_realises 2059744 (dec_false factILQEAFXLX3F7) (dec_false factSZPLXWFTCC2X) (dec_false factUJONS4T7UHBP) (dec_false factBHZS3CTHMIUB) (dec_false factDF3UQWGUAM2H) (dec_true factGFTPH5CGYHFS) (dec_true factVO23UFJMPULX) (dec_true factXTNP7W7HY7WL) (dec_true factVIYYXPFT6TP6) (dec_false factSXJSBIS4YLZZ) (dec_true fact25C676OUATZB) (dec_true factJ6JARCEFRY7A) (dec_false factMXY3KDMXVJ5J) (dec_true factSQOTJAH34IAB) (dec_true factN6FQFOTC5W5C) (dec_false factEU57CLE27V4M) (dec_true factHYL4TS2PD3R7) (dec_true factMA3565CJYYIC) (dec_true factLVLBALH3SVLA) (dec_true factTFDWUWKYC2IF) (dec_true fact3CUNQ2CSLY6V) (dec_false fact62WJA2LFVZFB) (dec_false fact5WOZIKVNKWU6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow25 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2059744 : Nat).testBit i.val) :=
  ⟨(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1), inferInstance, factPEABRB7YPSPL, realises25⟩
-- 11111100001010000011001: sierpinski-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness54 : (TopologyByExample.RigidSpace Prop) ∧ (TopologyByExample.FiniteHomeomorphismGroup Prop) ∧ (TopologyByExample.CountableHomeomorphismGroup Prop) ∧ (TopologyByExample.AbelianHomeomorphismGroup Prop) ∧ (TopologyByExample.TorsionHomeomorphismGroup Prop) ∧ (TopologyByExample.CompactOpenHomeoGroup Prop) ∧ (¬(TopologyByExample.HomogeneousSpace Prop)) ∧ (¬(TopologyByExample.BihomogeneousSpace Prop)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace Prop)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Prop) ∧ (¬(TopologyByExample.OpenOrbitsSpace Prop)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty Prop) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace Prop)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure Prop)) ∧ (¬(T1Space Prop)) ∧ (¬(T2Space Prop)) ∧ (CompactSpace Prop) ∧ (PreconnectedSpace Prop) ∧ (¬(TopologicalSpace.MetrizableSpace Prop)) ∧ (¬(DiscreteTopology Prop)) ∧ (Finite Prop) := ⟨factB75GWCR52KUL, factUWZPICPEFPGP, fact6GDMMFDNESR7, factYN2GNAL532RP, fact6CFZNOCNBKAN, factDS7XIITAPZS7, factZSA3HE55PLSN, factDXYC245C5EPT, factLATXZXZSEMB5, factIEWRV2NKMAQF, Shared00.factFQAMJXDNJTQR, factVVWO2PLXBAO2, factP43O4JUL4STO, factLIQCUXW3QU2U, factTEXDZLMHU5XQ, factTFSZV4WHF4RG, Shared00.factFZUQTQTVCIBE, Shared00.factHTMDBATKG7RS, Shared00.factUZIQASVHBG4V, Shared00.factV2SEGZ6QNXF5, Shared00.fact6YMMFVBHY2VP, Shared00.factPMOIWSQCAUFM, Shared00.factSTSGGNFX7QDY⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises54 : Core.studyRow (Prop) = (fun i ↦ (4985919 : Nat).testBit i.val) :=
  Core.mk_realises 4985919 (dec_true factB75GWCR52KUL) (dec_true factUWZPICPEFPGP) (dec_true fact6GDMMFDNESR7) (dec_true factYN2GNAL532RP) (dec_true fact6CFZNOCNBKAN) (dec_true factDS7XIITAPZS7) (dec_false factZSA3HE55PLSN) (dec_false factDXYC245C5EPT) (dec_false factLATXZXZSEMB5) (dec_false factIEWRV2NKMAQF) (dec_true Shared00.factFQAMJXDNJTQR) (dec_false factVVWO2PLXBAO2) (dec_true factP43O4JUL4STO) (dec_false factLIQCUXW3QU2U) (dec_false factTEXDZLMHU5XQ) (dec_false factTFSZV4WHF4RG) (dec_false Shared00.factFZUQTQTVCIBE) (dec_false Shared00.factHTMDBATKG7RS) (dec_true Shared00.factUZIQASVHBG4V) (dec_true Shared00.factV2SEGZ6QNXF5) (dec_false Shared00.fact6YMMFVBHY2VP) (dec_false Shared00.factPMOIWSQCAUFM) (dec_true Shared00.factSTSGGNFX7QDY)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow54 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4985919 : Nat).testBit i.val) :=
  ⟨(Prop), inferInstance, Shared00.factZ2JRGUGOX6HL, realises54⟩
-- 11111100001010000010001: sum(sierpinski-space, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (TopologyByExample.RigidSpace ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Prop) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Prop) ⊕ (Unit)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Prop) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Prop) ⊕ (Unit)))) ∧ (¬(T1Space ((Prop) ⊕ (Unit)))) ∧ (¬(T2Space ((Prop) ⊕ (Unit)))) ∧ (CompactSpace ((Prop) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((Prop) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Prop) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((Prop) ⊕ (Unit)))) ∧ (Finite ((Prop) ⊕ (Unit))) := ⟨factWL6ILMNH75ZH, factTHUOEJF5ICX4, factLAAXTFFH6AUY, fact3FIXDSHI7HW4, factV5YXYAS3SXQS, factL5HLGQ4SPW5K, factR7FF3RAZGC2V, factMYLBH54IVLG4, factCBISLUTY25CQ, factLKDF33NNZK57, fact55Y2A6VEDRV3, factGU2NWZCBLMWM, factPKY74VEURWQC, factKRBSUENNMRJI, factHPFWH4OV625D, factHRQZZ7MELL4K, factYU7Y3UYFHJVM, factKYJZ6DB7XYK5, factILC2C4IR3ICF, factDDSFLISPJDUW, factGBCBQSZREXP5, factXBFUEITE4YWY, fact7VR4GVXTAO7C⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((Prop) ⊕ (Unit)) = (fun i ↦ (4461631 : Nat).testBit i.val) :=
  Core.mk_realises 4461631 (dec_true factWL6ILMNH75ZH) (dec_true factTHUOEJF5ICX4) (dec_true factLAAXTFFH6AUY) (dec_true fact3FIXDSHI7HW4) (dec_true factV5YXYAS3SXQS) (dec_true factL5HLGQ4SPW5K) (dec_false factR7FF3RAZGC2V) (dec_false factMYLBH54IVLG4) (dec_false factCBISLUTY25CQ) (dec_false factLKDF33NNZK57) (dec_true fact55Y2A6VEDRV3) (dec_false factGU2NWZCBLMWM) (dec_true factPKY74VEURWQC) (dec_false factKRBSUENNMRJI) (dec_false factHPFWH4OV625D) (dec_false factHRQZZ7MELL4K) (dec_false factYU7Y3UYFHJVM) (dec_false factKYJZ6DB7XYK5) (dec_true factILC2C4IR3ICF) (dec_false factDDSFLISPJDUW) (dec_false factGBCBQSZREXP5) (dec_false factXBFUEITE4YWY) (dec_true fact7VR4GVXTAO7C)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4461631 : Nat).testBit i.val) :=
  ⟨((Prop) ⊕ (Unit)), inferInstance, factO2ZSVXGVTM6T, realises69⟩
-- 00110110011100001001000: sparse-gap-grid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness84 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SparseGapGrid.X) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (T1Space TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(T2Space TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(CompactSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (PreconnectedSpace TopologyByExample.Spaces.SparseGapGrid.X) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.SparseGapGrid.X)) ∧ (¬(Finite TopologyByExample.Spaces.SparseGapGrid.X)) := ⟨factVTJPJFIFR7XR, factCRX7EVV2D3JS, factGBX5TINY3HH4, factS4HGE7SRDOT5, factZF4HQYDM3AHR, factHPEHFPDHRRYQ, factY4H5PQAI47RW, fact2NG6QBIZTIH3, factDXXK7OIW52EN, factS2CZVGUKVLKS, factBC2ONTTSKIWL, factQIN4TDD2BTTI, factX32FVP6SIS7R, factU5UH43HD5RR5, factAPQTJLLJNVXK, factITC253AMBV7K, fact6W6V4YWJF2TI, factUNFZCKP4QZAX, factAC6GSTZ7GAZ2, factT2WXONV2PDCS, fact6RDU7STVERZE, factGJQ3DFSHUJGT, factB4Z7SVS4KJ5X⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises84 : Core.studyRow (TopologyByExample.Spaces.SparseGapGrid.X) = (fun i ↦ (593516 : Nat).testBit i.val) :=
  Core.mk_realises 593516 (dec_false factVTJPJFIFR7XR) (dec_false factCRX7EVV2D3JS) (dec_true factGBX5TINY3HH4) (dec_true factS4HGE7SRDOT5) (dec_false factZF4HQYDM3AHR) (dec_true factHPEHFPDHRRYQ) (dec_true factY4H5PQAI47RW) (dec_false fact2NG6QBIZTIH3) (dec_false factDXXK7OIW52EN) (dec_true factS2CZVGUKVLKS) (dec_true factBC2ONTTSKIWL) (dec_true factQIN4TDD2BTTI) (dec_false factX32FVP6SIS7R) (dec_false factU5UH43HD5RR5) (dec_false factAPQTJLLJNVXK) (dec_false factITC253AMBV7K) (dec_true fact6W6V4YWJF2TI) (dec_false factUNFZCKP4QZAX) (dec_false factAC6GSTZ7GAZ2) (dec_true factT2WXONV2PDCS) (dec_false fact6RDU7STVERZE) (dec_false factGJQ3DFSHUJGT) (dec_false factB4Z7SVS4KJ5X)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow84 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (593516 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.SparseGapGrid.X), inferInstance, fact7AVJSRJM2FFP, realises84⟩
-- 00000000000010001100100: sum(open-rigid-dendrite, baire-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness88 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (T1Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ))) ∧ (T2Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ))) ∧ (¬(DiscreteTopology ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) ∧ (¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)))) := ⟨factK23MWPZYSQWS, fact6KCJZBWPUTV4, factMGHKTL5AMC7O, factKBSDRC6YM6C4, fact32BIMXLAYDTY, factSGTFOMZB22NG, factW2IUK2WZHTPX, factXYFGAF764JIS, factHFUJ3UFUVPYC, factQW3FVJP4MENH, factGPXR6DWS2ZOY, factEKXBC2ZBS72U, factRGLZL2UVGZL3, fact3MIPXOQCVMD5, factF65G7EUEXBE4, factAH3B6RS4VCFX, factZY7USS6AVPKU, factKS2MWGHWFGZE, factZKK2MG6ROLQW, factWLGSJ4RDOEVA, factRCWY6KMGH5MC, factRE47TQIBRDA6, factWFG37JKXPEYK⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises88 : Core.studyRow ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)) = (fun i ↦ (1249280 : Nat).testBit i.val) :=
  Core.mk_realises 1249280 (dec_false factK23MWPZYSQWS) (dec_false fact6KCJZBWPUTV4) (dec_false factMGHKTL5AMC7O) (dec_false factKBSDRC6YM6C4) (dec_false fact32BIMXLAYDTY) (dec_false factSGTFOMZB22NG) (dec_false factW2IUK2WZHTPX) (dec_false factXYFGAF764JIS) (dec_false factHFUJ3UFUVPYC) (dec_false factQW3FVJP4MENH) (dec_false factGPXR6DWS2ZOY) (dec_false factEKXBC2ZBS72U) (dec_true factRGLZL2UVGZL3) (dec_false fact3MIPXOQCVMD5) (dec_false factF65G7EUEXBE4) (dec_false factAH3B6RS4VCFX) (dec_true factZY7USS6AVPKU) (dec_true factKS2MWGHWFGZE) (dec_false factZKK2MG6ROLQW) (dec_false factWLGSJ4RDOEVA) (dec_true factRCWY6KMGH5MC) (dec_false factRE47TQIBRDA6) (dec_false factWFG37JKXPEYK)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow88 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → ℕ)), inferInstance, factMULUKIMEOEVM, realises88⟩
-- 00000000001000000000000: sum(baire-space, countable-sum-sierpinski)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(T1Space ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(T2Space ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(Finite ((ℕ → ℕ) ⊕ (ℕ × Prop)))) := ⟨factDKSO4ADCAPTF, factVKLJT7U6DDPB, fact73GGW4KOJW5B, factKGTX5BOSTVR6, fact444YWKHKESFQ, factRTITCKEFUW55, factJKZ6BQMB77GJ, factYWXFEIOLUAKH, factMQ354LIZTPVQ, factTG36T6FDTJQR, factHNXJXCVHQHA3, factB3YNXD7IGLOY, factD3EQX4W6A4JJ, factRHWY3E5CGS3R, fact4UJD2ZR6Y5TY, fact5GMTYALKW4FE, factZZ2MFHSSIQDO, factBWG5YQ5C3L5A, fact2IAJTX7WW2D4, factEZRFMBKFAWO3, factIOPRKRCHXMX4, factFH3FDDKGEIOW, factMJJBYQUQCCH5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow ((ℕ → ℕ) ⊕ (ℕ × Prop)) = (fun i ↦ (1024 : Nat).testBit i.val) :=
  Core.mk_realises 1024 (dec_false factDKSO4ADCAPTF) (dec_false factVKLJT7U6DDPB) (dec_false fact73GGW4KOJW5B) (dec_false factKGTX5BOSTVR6) (dec_false fact444YWKHKESFQ) (dec_false factRTITCKEFUW55) (dec_false factJKZ6BQMB77GJ) (dec_false factYWXFEIOLUAKH) (dec_false factMQ354LIZTPVQ) (dec_false factTG36T6FDTJQR) (dec_true factHNXJXCVHQHA3) (dec_false factB3YNXD7IGLOY) (dec_false factD3EQX4W6A4JJ) (dec_false factRHWY3E5CGS3R) (dec_false fact4UJD2ZR6Y5TY) (dec_false fact5GMTYALKW4FE) (dec_false factZZ2MFHSSIQDO) (dec_false factBWG5YQ5C3L5A) (dec_false fact2IAJTX7WW2D4) (dec_false factEZRFMBKFAWO3) (dec_false factIOPRKRCHXMX4) (dec_false factFH3FDDKGEIOW) (dec_false factMJJBYQUQCCH5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1024 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (ℕ × Prop)), inferInstance, fact5GJUJ6IUGQFS, realises92⟩
-- 00000000001111000000000: sum(one-point-space, right-order-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness115 : (¬(TopologyByExample.RigidSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (Topology.WithUpper ℝ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T1Space ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(T2Space ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(CompactSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (Topology.WithUpper ℝ)))) ∧ (¬(Finite ((Unit) ⊕ (Topology.WithUpper ℝ)))) := ⟨factM45YZSLJSJMT, factURIH37FY7JEY, factT2JB6WPQLD4B, factMS5HZU7G2OGF, factYVMF2DKGWEYC, fact4OOCEFQ6I6OA, factERP6PZS5VVAS, fact3CTWKHAI4KSY, fact4TEOLEGQCTGL, fact26A7IKFCGSOI, factGYZLYGOBZYAV, fact2O5IHEN7ABWH, factVTNCZ7UHYUU4, factFYAB74WK3A5V, factA2MYUIXRUACD, fact3W6TYPYPCRB5, factURY67MPL43YL, factMZXANWWE7QRK, factMENBOOKRN72O, factCE3G3OXZPHT5, factQPPFZBFTR5JQ, factCFT6574M63PI, factLDQNNUWO5XAA⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises115 : Core.studyRow ((Unit) ⊕ (Topology.WithUpper ℝ)) = (fun i ↦ (15360 : Nat).testBit i.val) :=
  Core.mk_realises 15360 (dec_false factM45YZSLJSJMT) (dec_false factURIH37FY7JEY) (dec_false factT2JB6WPQLD4B) (dec_false factMS5HZU7G2OGF) (dec_false factYVMF2DKGWEYC) (dec_false fact4OOCEFQ6I6OA) (dec_false factERP6PZS5VVAS) (dec_false fact3CTWKHAI4KSY) (dec_false fact4TEOLEGQCTGL) (dec_false fact26A7IKFCGSOI) (dec_true factGYZLYGOBZYAV) (dec_true fact2O5IHEN7ABWH) (dec_true factVTNCZ7UHYUU4) (dec_true factFYAB74WK3A5V) (dec_false factA2MYUIXRUACD) (dec_false fact3W6TYPYPCRB5) (dec_false factURY67MPL43YL) (dec_false factMZXANWWE7QRK) (dec_false factMENBOOKRN72O) (dec_false factCE3G3OXZPHT5) (dec_false factQPPFZBFTR5JQ) (dec_false factCFT6574M63PI) (dec_false factLDQNNUWO5XAA)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15360 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (Topology.WithUpper ℝ)), inferInstance, fact6QYKXJSGZWOM, realises115⟩
-- 00000100000010101100100: sum(discrete-ordinal-limit-successors, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) := ⟨fact2JNVUNWXILRL, factDH674QPFTGF6, factA6IVRGUZIQWW, factDQSISZKI2ERO, fact5LNSLYEFDSAE, fact7DCAEBHZK6C2, factXV7UOYGLU7AB, factGGWXI42EA4CG, factTPXTMTAUQJSA, factRJAMQYJ4VNQA, factPRS2V2G46CYL, factHI2CXP3YQ2SA, fact3NZWDQKKLCVV, factKP7JKIIQKEST, factLJXZO3EJJQ5Q, factEPOMNCYLB2VK, factD2XBLGMM2VM6, factTMECDPPR3LZK, fact5JZNTCB2IGIF, factS76YQTM3LPBP, fact2643NV2KAVMV, factUHI4H6A5LWKK, fact7G67QQ32PCMM⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (1265696 : Nat).testBit i.val) :=
  Core.mk_realises 1265696 (dec_false fact2JNVUNWXILRL) (dec_false factDH674QPFTGF6) (dec_false factA6IVRGUZIQWW) (dec_false factDQSISZKI2ERO) (dec_false fact5LNSLYEFDSAE) (dec_true fact7DCAEBHZK6C2) (dec_false factXV7UOYGLU7AB) (dec_false factGGWXI42EA4CG) (dec_false factTPXTMTAUQJSA) (dec_false factRJAMQYJ4VNQA) (dec_false factPRS2V2G46CYL) (dec_false factHI2CXP3YQ2SA) (dec_true fact3NZWDQKKLCVV) (dec_false factKP7JKIIQKEST) (dec_true factLJXZO3EJJQ5Q) (dec_false factEPOMNCYLB2VK) (dec_true factD2XBLGMM2VM6) (dec_true factTMECDPPR3LZK) (dec_false fact5JZNTCB2IGIF) (dec_false factS76YQTM3LPBP) (dec_true fact2643NV2KAVMV) (dec_false factUHI4H6A5LWKK) (dec_false fact7G67QQ32PCMM)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1265696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, factIZZFSVHDD3UC, realises135⟩
-- 00000100001010101100100: sum(closed-infinite-broom, discrete-ordinal-limit-successors)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (T1Space ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (T2Space ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(Finite ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) := ⟨factOJRP766TSCND, factUNFLZG4C2ME6, factK7OWJJT5MNL6, factZHKS5ZIT3E22, factZO3JSYDGUXPW, factFPBNH3T4XUYI, factZJJJ3KRH4SXU, factDRDVW6ZJ3TSU, factZWDC4OFDQBEZ, factHJPESTKYS6NH, factLIQUHYOKRIZM, factBNU5ULUUWMJO, factV3BBUMZCEAXO, factFFAN6U3TYROF, factNTBSTV2FNUEG, fact6S3P2VQBWEAM, factHPUZVY4P6DL7, factRB76INFH77UE, factU3XCNPLRO6D7, factVJE73QOH4ZGR, factGTW4AERTGGBT, fact7EV62WIZXKCR, factV3BEJHZH7A3U⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow ((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) = (fun i ↦ (1266720 : Nat).testBit i.val) :=
  Core.mk_realises 1266720 (dec_false factOJRP766TSCND) (dec_false factUNFLZG4C2ME6) (dec_false factK7OWJJT5MNL6) (dec_false factZHKS5ZIT3E22) (dec_false factZO3JSYDGUXPW) (dec_true factFPBNH3T4XUYI) (dec_false factZJJJ3KRH4SXU) (dec_false factDRDVW6ZJ3TSU) (dec_false factZWDC4OFDQBEZ) (dec_false factHJPESTKYS6NH) (dec_true factLIQUHYOKRIZM) (dec_false factBNU5ULUUWMJO) (dec_true factV3BBUMZCEAXO) (dec_false factFFAN6U3TYROF) (dec_true factNTBSTV2FNUEG) (dec_false fact6S3P2VQBWEAM) (dec_true factHPUZVY4P6DL7) (dec_true factRB76INFH77UE) (dec_false factU3XCNPLRO6D7) (dec_false factVJE73QOH4ZGR) (dec_true factGTW4AERTGGBT) (dec_false fact7EV62WIZXKCR) (dec_false factV3BEJHZH7A3U)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1266720 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedInfiniteBroom) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)), inferInstance, fact4ENGM2MOJJ3Q, realises153⟩
-- 00110100001010000001000: closed-extension(sparse-gap-grid)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (¬(TopologyByExample.RigidSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X))) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)))) := ⟨fact7RPWOGLGSJFR, factTMNAXKVFNSCK, factX742EQZBKL5K, fact3SITBPRDVRCL, factD7S3RGKY24K6, factETHIOQPLDFC4, factAOGINEYJAKZW, factYGDPSVQ6L5FT, factIVRT74GV4TLA, fact56ULRFIR6O25, factKHYMA7ZURE37, factIPRNM3V627FI, factTQMLHVYU7FM5, factAJ6YWQPCTD44, factUQIH5ZMAK32Y, factTH5RELLL5P2G, factU6OF7FUYQQQE, fact55EZFBCONI6G, factUQYS333GWYIL, factRV6XDKY3K2HQ, fact7MDQDG4WEI5V, factE5R44IT5YCFH, factRQYUM2BRO5A2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)) = (fun i ↦ (529452 : Nat).testBit i.val) :=
  Core.mk_realises 529452 (dec_false fact7RPWOGLGSJFR) (dec_false factTMNAXKVFNSCK) (dec_true factX742EQZBKL5K) (dec_true fact3SITBPRDVRCL) (dec_false factD7S3RGKY24K6) (dec_true factETHIOQPLDFC4) (dec_false factAOGINEYJAKZW) (dec_false factYGDPSVQ6L5FT) (dec_false factIVRT74GV4TLA) (dec_false fact56ULRFIR6O25) (dec_true factKHYMA7ZURE37) (dec_false factIPRNM3V627FI) (dec_true factTQMLHVYU7FM5) (dec_false factAJ6YWQPCTD44) (dec_false factUQIH5ZMAK32Y) (dec_false factTH5RELLL5P2G) (dec_false factU6OF7FUYQQQE) (dec_false fact55EZFBCONI6G) (dec_false factUQYS333GWYIL) (dec_true factRV6XDKY3K2HQ) (dec_false fact7MDQDG4WEI5V) (dec_false factE5R44IT5YCFH) (dec_false factRQYUM2BRO5A2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (529452 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.Spaces.SparseGapGrid.X)), inferInstance, factZUQXMYWTPTV4, realises174⟩
-- 00011100000100101000000: boolean-incidence-sum
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness198 : (¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (T1Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ∧ (¬(T2Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (¬(CompactSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (¬(PreconnectedSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (¬(DiscreteTopology TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) ∧ (¬(Finite TopologyByExample.Spaces.Incidence.Periodic.spectrum.total)) := ⟨Shared00.factUNL7SH7CXXZM, Shared00.factJWEYFAX4M4VB, Shared00.factLLJUB7C64K6Q, Shared00.factBSS7UQKQBHIL, Shared00.factMGJ33CSVCMOX, Shared00.factH3YDGOKDUN5R, factU6UBTOSNFIYX, factLLFN7LGYRH56, factBAPPCNSS43N3, fact32QAMRORDQDH, Shared00.factANZ7ISNLWEWF, Shared00.fact3XJRNCB7X3CL, Shared00.factX7BCVK6VND5K, Shared00.factKC6GB75ND7X6, fact6F5BS7O3OUYJ, factO2LVGSSUZ4HC, Shared00.fact3AL74IFUBIJZ, Shared00.factBMILTHRFSD2M, Shared00.factAF37O2K4XGOZ, fact36ARO75S72D6, Shared00.factIXWGUYETY36T, Shared00.fact53S7DRD7JJKK, Shared00.factMIOXP7UWLJMI⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises198 : Core.studyRow (TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) = (fun i ↦ (84024 : Nat).testBit i.val) :=
  Core.mk_realises 84024 (dec_false Shared00.factUNL7SH7CXXZM) (dec_false Shared00.factJWEYFAX4M4VB) (dec_false Shared00.factLLJUB7C64K6Q) (dec_true Shared00.factBSS7UQKQBHIL) (dec_true Shared00.factMGJ33CSVCMOX) (dec_true Shared00.factH3YDGOKDUN5R) (dec_false factU6UBTOSNFIYX) (dec_false factLLFN7LGYRH56) (dec_false factBAPPCNSS43N3) (dec_false fact32QAMRORDQDH) (dec_false Shared00.factANZ7ISNLWEWF) (dec_true Shared00.fact3XJRNCB7X3CL) (dec_false Shared00.factX7BCVK6VND5K) (dec_false Shared00.factKC6GB75ND7X6) (dec_true fact6F5BS7O3OUYJ) (dec_false factO2LVGSSUZ4HC) (dec_true Shared00.fact3AL74IFUBIJZ) (dec_false Shared00.factBMILTHRFSD2M) (dec_false Shared00.factAF37O2K4XGOZ) (dec_false fact36ARO75S72D6) (dec_false Shared00.factIXWGUYETY36T) (dec_false Shared00.fact53S7DRD7JJKK) (dec_false Shared00.factMIOXP7UWLJMI)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow198 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (84024 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Spaces.Incidence.Periodic.spectrum.total), inferInstance, Shared00.fact4HZT25GQMDCV, realises198⟩
-- 00011100000110101000000: sum(boolean-incidence-sum, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness199 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (T1Space ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit))) ∧ (¬(T2Space ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (¬(CompactSpace ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) ∧ (¬(Finite ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)))) := ⟨factRJM2VBQBSRDW, factO45K3CT4ZFS5, factXPKSC43LQ3VB, factR76TZ66TPFCC, factNI5ASTOWO4IV, fact2P5KCKC6M75P, factQETQOF6EBSU7, factO6RC535Y56W6, factNKTXYIMV7VIA, factLTDSMY257F2W, factUFWFKTTKKBS5, factP3JPKRMYYJ6X, factF7P4BDSBDS72, factLVDDA5FCPJ76, factQDZPGZ7DVFPB, factENIL3PVXL5BY, factBMJQZC6LOR7J, factYUPGL34UI7BS, factBWPRTSKJIMO5, factIFHQOTMU4RLB, factNMJZKWLGC4JN, factXODDTESNQ7MS, factJHYMBW2ZCAE6⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises199 : Core.studyRow ((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)) = (fun i ↦ (88120 : Nat).testBit i.val) :=
  Core.mk_realises 88120 (dec_false factRJM2VBQBSRDW) (dec_false factO45K3CT4ZFS5) (dec_false factXPKSC43LQ3VB) (dec_true factR76TZ66TPFCC) (dec_true factNI5ASTOWO4IV) (dec_true fact2P5KCKC6M75P) (dec_false factQETQOF6EBSU7) (dec_false factO6RC535Y56W6) (dec_false factNKTXYIMV7VIA) (dec_false factLTDSMY257F2W) (dec_false factUFWFKTTKKBS5) (dec_true factP3JPKRMYYJ6X) (dec_true factF7P4BDSBDS72) (dec_false factLVDDA5FCPJ76) (dec_true factQDZPGZ7DVFPB) (dec_false factENIL3PVXL5BY) (dec_true factBMJQZC6LOR7J) (dec_false factYUPGL34UI7BS) (dec_false factBWPRTSKJIMO5) (dec_false factIFHQOTMU4RLB) (dec_false factNMJZKWLGC4JN) (dec_false factXODDTESNQ7MS) (dec_false factJHYMBW2ZCAE6)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow199 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (88120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) ⊕ (Unit)), inferInstance, fact5EKJEUNA7RQH, realises199⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
