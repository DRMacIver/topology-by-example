/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AttachedLinesCovers
public import TopologyByExample.Theorems.AttachedLineSeparation
public import TopologyByExample.Theorems.AttachedLineStructure
public import TopologyByExample.Theorems.AttachedLineWeight
public import TopologyByExample.Theorems.ConeAttachmentD
public import TopologyByExample.Theorems.AttachedLineWeak
public import TopologyByExample.Theorems.UniformConeTransfers
public import TopologyByExample.Theorems.UniformConeCovering
public import TopologyByExample.Theorems.TinyBundle039
import TopologyByExample.Operators.GapTransfers
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.CompactParacompactTransfers
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.LeafBundle031
import TopologyByExample.Theorems.UniformConeCompact
import TopologyByExample.Theorems.UniformConeMetric
import TopologyByExample.Theorems.TinyBundle044

/-!
# Lines attached to the points of a uniform cone

Coning connects the base and preserves the Lindelöf property. Attaching
lines then makes every point a cut point, while preserving meta-Lindelöfness.
Both operations retain a closed copy of the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set Topology TopologicalSpace

namespace TopologyByExample

/-- Height distinguishes all points of a radial segment. -/
theorem UniformCone.radial_injective {X : Type*} (x : X) :
    Function.Injective (radial x) := by
  intro s t h
  exact Subtype.ext (by simpa only [height_radial] using congrArg height h)

/-- The base and one radial segment suffice for the lower bound. -/
theorem UniformCone.cardinality {X : Type*} [TopologicalSpace X] [Nonempty X] :
    #(UniformCone X) = max #X 𝔠 := by
  have h := lift_mk_le'.mpr (show Nonempty (unitInterval ↪ UniformCone X) from
    ⟨⟨_, radial_injective (Classical.arbitrary X)⟩⟩)
  rw [mk_unitInterval, lift_continuum, lift_uzero] at h
  refine le_antisymm ?_ (max_le (mk_le_of_injective isEmbedding_base.injective) h)
  change #(Option (X × ConeHeight)) ≤ max #X 𝔠
  rw [mk_option, mk_prod, lift_uzero]
  have hch : #ConeHeight ≤ 𝔠 := by
    rw [← mk_real]
    exact mk_le_of_injective Subtype.val_injective
  have hω := aleph0_le_continuum.trans (le_max_right #X 𝔠)
  refine (add_le_add ?_ (one_le_aleph0.trans hω)).trans_eq (add_eq_self hω)
  exact (mul_le_mul' (le_max_left _ _)
    ((lift_le_continuum.mpr hch).trans (le_max_right _ _))).trans_eq (mul_eq_self hω)

/-- A single radial segment suffices for uncountability. -/
theorem UniformCone.uncountable {X : Type*} [TopologicalSpace X] [Nonempty X] :
    Uncountable (UniformCone X) :=
  aleph0_lt_mk_iff.mp (by rw [cardinality]; exact aleph0_lt_continuum.trans_le (le_max_right _ _))

namespace AttachedCone

/-- Attach a line at every point of the uniform-height cone. -/
abbrev Space (X : Type*) := AttachedLines (UniformCone X)

variable {X : Type*} [TopologicalSpace X]

/-- The original space occurs as the zero section over the top of the cone. -/
theorem closedEmbedding :
    IsClosedEmbedding (AttachedLines.zeroSection ∘ (UniformCone.base : X → UniformCone X)) :=
  AttachedLines.closedEmbedding.comp UniformCone.isClosedEmbedding_base

/-- Every point of the space with attached lines is a cut point. -/
theorem cutPointSpace [T1Space X] : CutPointSpace (Space X) := by
  have : T1Space (UniformCone X) := UniformCone.t1Space
  exact AttachedLines.cutPointSpace

/-- Distinct points can be separated by projection or by height. -/
theorem t2 [T2Space X] : T2Space (Space X) := AttachedLines.t2

/-- Normality of the core is sufficient for normality after attachment. -/
theorem normal [NormalSpace X] [CountablyParacompactSpace X] : NormalSpace (Space X) := by
  have : NormalSpace (UniformCone X) := UniformCone.normalSpace_of_countablyParacompactSpace
  exact AttachedLines.normal

/-- Perfect normality is an invariant of both operations. -/
theorem perfectlyNormalSpace_iff : PerfectlyNormalSpace (Space X) ↔ PerfectlyNormalSpace X :=
  AttachedLines.perfectlyNormalSpace_iff.trans UniformCone.perfectlyNormalSpace_iff

/-- Punctured intervals give local π-bases on every line. -/
theorem countablePiCharacter : CountablePiCharacter (Space X) :=
  AttachedLines.countablePiCharacter

/-- A metric base suffices for a continuous injection of the space into a metric space. -/
theorem submetrizable [MetrizableSpace X] : SubmetrizableSpace (Space X) := by
  have : MetrizableSpace (UniformCone X) := UniformCone.metric_of_base
  exact AttachedLines.submetrizableSpace_iff.mpr inferInstance

/-- First countability on the base suffices to distinguish points by countably many opens. -/
theorem gdeltaPoints [FirstCountableTopology X] [T1Space X] :
    ∀ p : Space X, IsGδ ({p} : Set (Space X)) := by
  have : FirstCountableTopology (UniformCone X) :=
    UniformCone.firstCountableTopology_iff.mpr inferInstance
  have : T1Space (UniformCone X) := UniformCone.t1Space
  exact AttachedLines.gdeltaPoints_iff.mpr gdeltaPoints_of_firstCountable

/-- A singleton which is not a Gδ remains so in the larger space. -/
theorem not_gdeltaPoints (h : ¬∀ x : X, IsGδ ({x} : Set X)) :
    ¬∀ p : Space X, IsGδ ({p} : Set (Space X)) := by
  intro hp
  apply h
  intro x
  let f : X → Space X := AttachedLines.zeroSection ∘ UniformCone.base
  have he : f ⁻¹' {f x} = {x} := by
    ext y
    exact (show Function.Injective f from closedEmbedding.injective).eq_iff
  rw [← he]
  exact (hp _).preimage closedEmbedding.continuous

/-- Contract first the lines and then the cone. -/
theorem contractible : ContractibleSpace (Space X) := by
  obtain ⟨e⟩ := AttachedLines.homotopyEquiv (UniformCone X)
  exact (CWComplexes.contractibleSpace_iff_of_homotopyEquiv e).mp
    GapTransfers.contractibleSpace_uniformCone

/-- Join distinct points by injective paths through the zero section if necessary. -/
theorem injectivelyPathConnected : InjectivelyPathConnectedSpace (Space X) := by
  have : InjectivelyPathConnectedSpace (UniformCone X) :=
    UniformCone.injectivelyPathConnectedSpace_any
  exact AttachedLines.injectivelyPathConnected

/-- Local connectedness of the resulting space is equivalent to that of the base. -/
theorem locallyConnectedSpace_iff : LocallyConnectedSpace (Space X) ↔ LocallyConnectedSpace X :=
  AttachedLines.locallyConnectedSpace_iff.trans
    ⟨fun _ ↦ UniformCone.locallyConnectedSpace_of, fun _ ↦ UniformCone.locallyConnectedSpace⟩

/-- Both operations preserve local path connectedness. -/
theorem locallyPathConnected [LocallyPathConnectedSpace X] :
    LocallyPathConnectedSpace (Space X) := by
  have : LocallyPathConnectedSpace (UniformCone X) := UniformCone.locallyPathConnectedSpace
  exact AttachedLines.locallyPathConnected

/-- Weak first countability follows from first countability of the base. -/
theorem weak [FirstCountableTopology X] : RadialMore.Weak (Space X) := by
  have : FirstCountableTopology (UniformCone X) :=
    UniformCone.firstCountableTopology_iff.mpr inferInstance
  have : RadialMore.Weak (UniformCone X) := RadialMore.weak_first
  exact AttachedLines.weak

/-- Each line is Baire and any dense open set has dense open trace on it. -/
theorem baireSpace : BaireSpace (Space X) := AttachedLines.baireSpace

/-- A height shift into a fixed line has no fixed point. -/
theorem not_fixedPointProperty : ¬FixedPointProperty (Space X) :=
  AttachedLines.not_fixedPointProperty

/-- Compact neighbourhoods exist off the zero section. -/
theorem not_nowhereLocallyCompact : ¬NowhereLocallyCompactSpace (Space X) :=
  AttachedLines.not_nowhereLocallyCompact

/-- The radial segments already force large weight. -/
theorem not_smallWeight [Nonempty X] : ¬WeightAtMostContinuum (Space X) :=
  AttachedLines.not_smallWeight _ (UniformCone.continuous_radial (Classical.arbitrary X))
    (UniformCone.radial_injective _)

/-- The attachment does not change the cardinality of the cone. -/
theorem cardinality [Nonempty X] : #(Space X) = max #X 𝔠 := by
  let e : Space X ≃ UniformCone X × ℝ :=
    ⟨fun p ↦ (p.base, p.height), fun q ↦ ⟨q.1, q.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [mk_congr e, mk_prod, lift_uzero, mk_real, lift_continuum, UniformCone.cardinality]
  exact mul_eq_left (aleph0_le_continuum.trans (le_max_right _ _)) (le_max_right _ _)
    continuum_ne_zero

/-- A closed discrete subset has the full cardinality of the space. -/
theorem closedDiscrete [Nonempty X] :
    ∃ S : Set (Space X), IsClosed S ∧ IsDiscrete S ∧ #(Space X) = #S := by
  obtain ⟨S, hc, hd, he⟩ := AttachedLines.largeClosedDiscrete (UniformCone X)
  exact ⟨S, hc, hd, by rw [he, cardinality, UniformCone.cardinality]⟩

/-- In particular the space contains a closed discrete set of size at least continuum. -/
theorem closedDiscreteContinuum [Nonempty X] :
    ∃ S : Set (Space X), IsClosed S ∧ IsDiscrete S ∧ 𝔠 ≤ #S := by
  obtain ⟨S, hc, hd, he⟩ := closedDiscrete (X := X)
  exact ⟨S, hc, hd, by rw [← he, cardinality]; exact le_max_right _ _⟩

/-- Every dense set meets all the punctured lines. -/
theorem density [Nonempty X] : Cardinals.density (Space X) = max #X 𝔠 := by
  have hω := aleph0_le_continuum.trans (le_max_right #X 𝔠)
  refine le_antisymm ((Cardinals.density_le_of_dense dense_univ).trans
    (max_le hω (by rw [mk_univ, cardinality]))) ?_
  obtain ⟨D, hd, hD⟩ := Cardinals.exists_dense_mk_le_density (Space X)
  have hs : Function.Surjective (fun p : D ↦ p.val.base) := by
    intro x
    obtain ⟨p, ⟨hp, _⟩, hpd⟩ := hd.inter_open_nonempty _ (AttachedLines.open_punctured x)
      ⟨AttachedLines.line x 1, rfl, one_ne_zero⟩
    exact ⟨⟨p, hpd⟩, hp⟩
  rw [← UniformCone.cardinality]
  exact (mk_le_of_surjective hs).trans hD

/-- Uncountably many pairwise disjoint open punctured lines. -/
theorem not_ccc [Nonempty X] :
    ¬∀ S : Set (Set (Space X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  have : Uncountable (UniformCone X) := UniformCone.uncountable
  exact AttachedLines.not_ccc

/-- Countably many points cannot break up all the lines. -/
theorem not_dispersion [Nonempty X] : ¬HasCountableDispersionSet (Space X) := by
  have : Uncountable (UniformCone X) := UniformCone.uncountable
  exact AttachedLines.not_dispersion

private theorem nonDiscrete [Nonempty X] : ¬DiscreteTopology (UniformCone X) := by
  intro h
  have : Nontrivial (UniformCone X) := UniformCone.nontrivial
  exact not_subsingleton (UniformCone X) subsingleton_of_preconnected_totallyDisconnected

/-- The cone has a nonisolated point, where the attachment fails to be Fréchet. -/
theorem not_frechet [T1Space X] [Nonempty X] : ¬FrechetUrysohnSpace (Space X) := by
  intro h
  have : T1Space (UniformCone X) := UniformCone.t1Space
  exact nonDiscrete (X := X) AttachedLines.discrete_of_frechet

/-- A nonisolated root cannot have a compact neighbourhood. -/
theorem not_weaklyLocallyCompact [T1Space X] [Nonempty X] :
    ¬WeaklyLocallyCompactSpace (Space X) := by
  intro h
  have : T1Space (UniformCone X) := UniformCone.t1Space
  exact nonDiscrete (X := X) AttachedLines.discrete_of_weaklyLocallyCompact

/-- A Lindelöf base gives a meta-Lindelöf space with attached lines. -/
theorem metaLindelof [LindelofSpace X] : MetaLindelofSpace (Space X) := by
  have : LindelofSpace (UniformCone X) := UniformCone.lindelofSpace_iff.mpr inferInstance
  have : ParaLindelofSpace (UniformCone X) := para_of_lindelof
  have : MetaLindelofSpace (UniformCone X) := meta_of_para
  exact AttachedLines.metaLindelof_iff.mpr inferInstance

/-- The two operations each preserve and reflect paracompactness. -/
theorem paracompactSpace_iff : ParacompactSpace (Space X) ↔ ParacompactSpace X :=
  AttachedLines.paracompactSpace_iff.trans UniformCone.paracompactSpace_iff

/-- The two operations each preserve and reflect the D-space property. -/
theorem vanDouwenDSpace_iff : VanDouwenDSpace (Space X) ↔ VanDouwenDSpace X :=
  AttachedLines.vanDouwenDSpace_iff.trans UniformCone.vanDouwenDSpace_iff

/-- A closed copy of a non-D base is the obstruction. -/
theorem not_vanDouwenDSpace (h : ¬VanDouwenDSpace X) : ¬VanDouwenDSpace (Space X) :=
  mt vanDouwenDSpace_iff.mp h

end AttachedCone
end TopologyByExample
