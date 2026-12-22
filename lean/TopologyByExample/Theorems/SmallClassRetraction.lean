/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedPointCurves
public import TopologyByExample.Theorems.PseudonormalPaths
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.CompactCircleCriteria
import TopologyByExample.Theorems.CurveHomologyTransfer
import TopologyByExample.Theorems.HomologyPairs
import all TopologyByExample.Theorems.DendriteRecognition
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.NetworkMultiplicity
import all TopologyByExample.Theorems.QuotientDimensionOne

/-!
# Pseudonormal spaces with countable indistinguishability classes

Pseudonormality descends to the Kolmogorov quotient when its fibres are countable.
If point closures are compact, the closed points of this quotient form a Hausdorff
retract homotopy equivalent to the original space. For splicing paths one can
apply the separation argument in the original space to minimal closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology SeparationQuotient

namespace TopologyByExample.SmallClassRetraction

open KolmogorovQuotient

variable {X : Type*} [TopologicalSpace X]

/-- A countable set in the quotient has countable preimage when its fibres
are countable. -/
theorem countable_preimage (hf : ∀ x : X, {y : X | Inseparable y x}.Countable)
    {A : Set (SeparationQuotient X)} (ha : A.Countable) :
    (mk ⁻¹' A).Countable := by
  refine (ha.biUnion fun q _ ↦ hf (mkSection q)).mono fun x hx ↦ ?_
  exact mem_iUnion₂.mpr ⟨mk x, hx, mk_eq_mk.mp (mk_mkSection _).symm⟩

variable [PseudonormalSpace X]

/-- Separate preimages in the domain and pull the separation back along a section. -/
theorem pseudonormal (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) :
    PseudonormalSpace (SeparationQuotient X) := by
  constructor
  intro A B hA ha hb hd
  have h := PseudonormalSpace.out (countable_preimage hf hA) (ha.preimage continuous_mk)
    (hb.preimage continuous_mk) (hd.preimage mk)
  simpa only [preimage_preimage, Function.comp_def, mk_mkSection, preimage_id'] using
    h.preimage continuous_mkSection

section General

variable (hc : ∀ x : X, IsCompact (closure ({x} : Set X)))
  (hf : ∀ x : X, {y : X | Inseparable y x}.Countable)
include hc hf

/-- Each point closure in the Kolmogorov quotient is compact and contains a closed
point. Pseudonormality makes the resulting retraction continuous. -/
theorem retraction : Nonempty (ClosedPointRetraction (SeparationQuotient X)) := by
  have := pseudonormal hf
  apply ClosedPointRetraction.of_pseudonormal
  intro q
  obtain ⟨x, rfl⟩ := surjective_mk q
  apply closedPoint_of_compact_closure_singleton
  simpa only [image_mk_closure, image_singleton] using (hc x).image continuous_mk

/-- Minimal closed subsets of the point closures suffice to splice injective paths. -/
theorem paths [PreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] :
    InjectivelyPathConnectedSpace X :=
  MinimalSeparation.paths (MinimalSeparation.tests hc hf)

variable [DimAtMostOneSpace X]

/-- The higher homotopy groups vanish in dimension at most one. -/
theorem aspherical : AsphericalSpace X := by
  obtain ⟨h⟩ := retraction hc hf
  have := quotient_dim (X := X)
  exact asphericalSpace_iff.mp h.aspherical

/-- In dimension at most one every fundamental group is torsion-free. -/
theorem torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace X := by
  obtain ⟨h⟩ := retraction hc hf
  have := quotient_dim (X := X)
  exact torsionFreeFundamentalGroupSpace_iff.mp h.torsionFreeFundamentalGroup

/-- In dimension at most one all integral homology groups are torsion-free. -/
theorem torsionFreeHomology : TorsionFreeHomologySpace X := by
  obtain ⟨h⟩ := retraction hc hf
  have := quotient_dim (X := X)
  exact torsionFreeHomologySpace_iff.mp h.torsionFreeHomology

/-- Trivial first homology forces finite fundamental groups in dimension at most one. -/
theorem finite_of_trivial [ht : TrivialFirstHomologySpace X] :
    FiniteFundamentalGroupSpace X := by
  obtain ⟨h⟩ := retraction hc hf
  have := quotient_dim (X := X)
  have := trivialFirstHomologySpace_iff.mpr ht
  exact finiteFundamentalGroupSpace_iff.mp h.finite_of_trivial

/-- Finite generation of first homology over any nontrivial commutative ring
excludes arbitrarily small essential loops. -/
theorem semiSimple (R : Type) [CommRing R] [Nontrivial R]
    (hfg : Module.Finite R (SingularHomology R X 1)) : LocalHomotopy.SemiSimple X := by
  obtain ⟨h⟩ := retraction hc hf
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  have := quotient_dim (X := X)
  exact DendriteCriteria.semiSimple_of_homotopyEquiv e
    (h.semiSimple R (Module.Finite.equiv (homotopyEquivSingularHomologyEquiv R e 1)))

/-- Apply the criterion to integral homology. -/
theorem semiSimple_of_fg_homology [h : FinitelyGeneratedHomologySpace X] :
    LocalHomotopy.SemiSimple X :=
  semiSimple hc hf ℤ (h.fg 1)

/-- Euler characteristic zero supplies finite-dimensional first rational homology. -/
theorem semiSimple_of_euler [h : EulerCharacteristicZeroSpace X] :
    LocalHomotopy.SemiSimple X := by
  obtain ⟨_, _, hfg, _⟩ := h.out
  exact semiSimple hc hf ℚ (hfg 1)

/-- For path connected spaces, use the abelianization of the fundamental group. -/
theorem semiSimple_of_fg_pi [PathPreconnectedSpace X] [FinitelyGeneratedFundamentalGroupSpace X] :
    LocalHomotopy.SemiSimple X := by
  intro x
  have : Nonempty X := ⟨x⟩
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  exact semiSimple hc hf ℤ PolishSpaces.fg_first_of_fg_pi x

end General

section Submetacompact

variable [SubmetacompactSpace X]

section Paths

variable [PreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X]

/-- Splice injective paths when the homeomorphism group is countable. -/
theorem submeta_countable_paths [CountableHomeomorphismGroup X] :
    InjectivelyPathConnectedSpace X :=
  paths isCompact_closure_singleton_of_submetacompact NetworkMultiplicity.countable

/-- Splice injective paths when the homeomorphism group is abelian. -/
theorem submeta_abelian_paths [AbelianHomeomorphismGroup X] :
    InjectivelyPathConnectedSpace X :=
  paths isCompact_closure_singleton_of_submetacompact NetworkMultiplicity.abelian

/-- Splice injective paths when every homeomorphism is periodic. -/
theorem submeta_torsion_paths [TorsionHomeomorphismGroup X] :
    InjectivelyPathConnectedSpace X :=
  paths isCompact_closure_singleton_of_submetacompact NetworkMultiplicity.torsion

end Paths

variable [DimAtMostOneSpace X]

section Countable

variable [CountableHomeomorphismGroup X]

/-- Asphericity for a countable homeomorphism group. -/
theorem submeta_countable_aspherical : AsphericalSpace X :=
  aspherical isCompact_closure_singleton_of_submetacompact NetworkMultiplicity.countable

/-- All fundamental groups are torsion-free. -/
theorem submeta_countable_torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace X :=
  torsionFreeFundamentalGroup isCompact_closure_singleton_of_submetacompact
    NetworkMultiplicity.countable

/-- Integral homology is torsion-free. -/
theorem submeta_countable_torsionFreeHomology : TorsionFreeHomologySpace X :=
  torsionFreeHomology isCompact_closure_singleton_of_submetacompact NetworkMultiplicity.countable

/-- Trivial first homology forces finite fundamental groups. -/
theorem submeta_countable_finite_of_trivial [TrivialFirstHomologySpace X] :
    FiniteFundamentalGroupSpace X :=
  finite_of_trivial isCompact_closure_singleton_of_submetacompact NetworkMultiplicity.countable

/-- Finite generation of homology excludes arbitrarily small essential loops. -/
theorem submeta_countable_semiSimple_of_fg_homology [FinitelyGeneratedHomologySpace X] :
    LocalHomotopy.SemiSimple X :=
  semiSimple_of_fg_homology isCompact_closure_singleton_of_submetacompact
    NetworkMultiplicity.countable

/-- The semilocal criterion with Euler characteristic zero. -/
theorem submeta_countable_semiSimple_of_euler [EulerCharacteristicZeroSpace X] :
    LocalHomotopy.SemiSimple X :=
  semiSimple_of_euler isCompact_closure_singleton_of_submetacompact NetworkMultiplicity.countable

/-- The semilocal criterion with finitely generated fundamental group. -/
theorem submeta_countable_semiSimple_of_fg_pi [PathPreconnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] : LocalHomotopy.SemiSimple X :=
  semiSimple_of_fg_pi isCompact_closure_singleton_of_submetacompact NetworkMultiplicity.countable

end Countable

section Abelian

variable [AbelianHomeomorphismGroup X]

/-- Asphericity for an abelian homeomorphism group. -/
theorem submeta_abelian_aspherical : AsphericalSpace X :=
  aspherical isCompact_closure_singleton_of_submetacompact NetworkMultiplicity.abelian

/-- All fundamental groups are torsion-free. -/
theorem submeta_abelian_torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace X :=
  torsionFreeFundamentalGroup isCompact_closure_singleton_of_submetacompact
    NetworkMultiplicity.abelian

/-- Integral homology is torsion-free. -/
theorem submeta_abelian_torsionFreeHomology : TorsionFreeHomologySpace X :=
  torsionFreeHomology isCompact_closure_singleton_of_submetacompact NetworkMultiplicity.abelian

/-- Trivial first homology forces finite fundamental groups. -/
theorem submeta_abelian_finite_of_trivial [TrivialFirstHomologySpace X] :
    FiniteFundamentalGroupSpace X :=
  finite_of_trivial isCompact_closure_singleton_of_submetacompact NetworkMultiplicity.abelian

/-- Finite generation of homology excludes arbitrarily small essential loops. -/
theorem submeta_abelian_semiSimple_of_fg_homology [FinitelyGeneratedHomologySpace X] :
    LocalHomotopy.SemiSimple X :=
  semiSimple_of_fg_homology isCompact_closure_singleton_of_submetacompact
    NetworkMultiplicity.abelian

/-- The semilocal criterion with Euler characteristic zero. -/
theorem submeta_abelian_semiSimple_of_euler [EulerCharacteristicZeroSpace X] :
    LocalHomotopy.SemiSimple X :=
  semiSimple_of_euler isCompact_closure_singleton_of_submetacompact NetworkMultiplicity.abelian

/-- The semilocal criterion with finitely generated fundamental group. -/
theorem submeta_abelian_semiSimple_of_fg_pi [PathPreconnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] : LocalHomotopy.SemiSimple X :=
  semiSimple_of_fg_pi isCompact_closure_singleton_of_submetacompact NetworkMultiplicity.abelian

end Abelian

section Torsion

variable [TorsionHomeomorphismGroup X]

/-- Asphericity when every homeomorphism is periodic. -/
theorem submeta_torsion_aspherical : AsphericalSpace X :=
  aspherical isCompact_closure_singleton_of_submetacompact NetworkMultiplicity.torsion

/-- All fundamental groups are torsion-free. -/
theorem submeta_torsion_torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace X :=
  torsionFreeFundamentalGroup isCompact_closure_singleton_of_submetacompact
    NetworkMultiplicity.torsion

/-- Integral homology is torsion-free. -/
theorem submeta_torsion_torsionFreeHomology : TorsionFreeHomologySpace X :=
  torsionFreeHomology isCompact_closure_singleton_of_submetacompact NetworkMultiplicity.torsion

/-- Trivial first homology forces finite fundamental groups. -/
theorem submeta_torsion_finite_of_trivial [TrivialFirstHomologySpace X] :
    FiniteFundamentalGroupSpace X :=
  finite_of_trivial isCompact_closure_singleton_of_submetacompact NetworkMultiplicity.torsion

/-- Finite generation of homology excludes arbitrarily small essential loops. -/
theorem submeta_torsion_semiSimple_of_fg_homology [FinitelyGeneratedHomologySpace X] :
    LocalHomotopy.SemiSimple X :=
  semiSimple_of_fg_homology isCompact_closure_singleton_of_submetacompact
    NetworkMultiplicity.torsion

/-- The semilocal criterion with Euler characteristic zero. -/
theorem submeta_torsion_semiSimple_of_euler [EulerCharacteristicZeroSpace X] :
    LocalHomotopy.SemiSimple X :=
  semiSimple_of_euler isCompact_closure_singleton_of_submetacompact NetworkMultiplicity.torsion

/-- The semilocal criterion with finitely generated fundamental group. -/
theorem submeta_torsion_semiSimple_of_fg_pi [PathPreconnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] : LocalHomotopy.SemiSimple X :=
  semiSimple_of_fg_pi isCompact_closure_singleton_of_submetacompact NetworkMultiplicity.torsion

end Torsion

end Submetacompact

section MetaLindelof

variable [MetaLindelofSpace X] [CountablyMetacompactSpace X]

section Paths

variable [PreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X]

/-- Splice injective paths when the homeomorphism group is countable. -/
theorem meta_countable_paths [CountableHomeomorphismGroup X] :
    InjectivelyPathConnectedSpace X :=
  paths isCompact_closure_singleton_of_meta_countablyMetacompact NetworkMultiplicity.countable

/-- Splice injective paths when the homeomorphism group is abelian. -/
theorem meta_abelian_paths [AbelianHomeomorphismGroup X] :
    InjectivelyPathConnectedSpace X :=
  paths isCompact_closure_singleton_of_meta_countablyMetacompact NetworkMultiplicity.abelian

/-- Splice injective paths when every homeomorphism is periodic. -/
theorem meta_torsion_paths [TorsionHomeomorphismGroup X] :
    InjectivelyPathConnectedSpace X :=
  paths isCompact_closure_singleton_of_meta_countablyMetacompact NetworkMultiplicity.torsion

end Paths

variable [DimAtMostOneSpace X]

section Countable

variable [CountableHomeomorphismGroup X]

/-- Asphericity for a countable homeomorphism group. -/
theorem meta_countable_aspherical : AsphericalSpace X :=
  aspherical isCompact_closure_singleton_of_meta_countablyMetacompact NetworkMultiplicity.countable

/-- All fundamental groups are torsion-free. -/
theorem meta_countable_torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace X :=
  torsionFreeFundamentalGroup isCompact_closure_singleton_of_meta_countablyMetacompact
    NetworkMultiplicity.countable

/-- Integral homology is torsion-free. -/
theorem meta_countable_torsionFreeHomology : TorsionFreeHomologySpace X :=
  torsionFreeHomology isCompact_closure_singleton_of_meta_countablyMetacompact
    NetworkMultiplicity.countable

/-- Trivial first homology forces finite fundamental groups. -/
theorem meta_countable_finite_of_trivial [TrivialFirstHomologySpace X] :
    FiniteFundamentalGroupSpace X :=
  finite_of_trivial isCompact_closure_singleton_of_meta_countablyMetacompact
    NetworkMultiplicity.countable

/-- Finite generation of homology excludes arbitrarily small essential loops. -/
theorem meta_countable_semiSimple_of_fg_homology [FinitelyGeneratedHomologySpace X] :
    LocalHomotopy.SemiSimple X :=
  semiSimple_of_fg_homology isCompact_closure_singleton_of_meta_countablyMetacompact
    NetworkMultiplicity.countable

/-- The semilocal criterion with Euler characteristic zero. -/
theorem meta_countable_semiSimple_of_euler [EulerCharacteristicZeroSpace X] :
    LocalHomotopy.SemiSimple X :=
  semiSimple_of_euler isCompact_closure_singleton_of_meta_countablyMetacompact
    NetworkMultiplicity.countable

/-- The semilocal criterion with finitely generated fundamental group. -/
theorem meta_countable_semiSimple_of_fg_pi [PathPreconnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] : LocalHomotopy.SemiSimple X :=
  semiSimple_of_fg_pi isCompact_closure_singleton_of_meta_countablyMetacompact
    NetworkMultiplicity.countable

end Countable

section Abelian

variable [AbelianHomeomorphismGroup X]

/-- Asphericity for an abelian homeomorphism group. -/
theorem meta_abelian_aspherical : AsphericalSpace X :=
  aspherical isCompact_closure_singleton_of_meta_countablyMetacompact NetworkMultiplicity.abelian

/-- All fundamental groups are torsion-free. -/
theorem meta_abelian_torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace X :=
  torsionFreeFundamentalGroup isCompact_closure_singleton_of_meta_countablyMetacompact
    NetworkMultiplicity.abelian

/-- Integral homology is torsion-free. -/
theorem meta_abelian_torsionFreeHomology : TorsionFreeHomologySpace X :=
  torsionFreeHomology isCompact_closure_singleton_of_meta_countablyMetacompact
    NetworkMultiplicity.abelian

/-- Trivial first homology forces finite fundamental groups. -/
theorem meta_abelian_finite_of_trivial [TrivialFirstHomologySpace X] :
    FiniteFundamentalGroupSpace X :=
  finite_of_trivial isCompact_closure_singleton_of_meta_countablyMetacompact
    NetworkMultiplicity.abelian

/-- Finite generation of homology excludes arbitrarily small essential loops. -/
theorem meta_abelian_semiSimple_of_fg_homology [FinitelyGeneratedHomologySpace X] :
    LocalHomotopy.SemiSimple X :=
  semiSimple_of_fg_homology isCompact_closure_singleton_of_meta_countablyMetacompact
    NetworkMultiplicity.abelian

/-- The semilocal criterion with Euler characteristic zero. -/
theorem meta_abelian_semiSimple_of_euler [EulerCharacteristicZeroSpace X] :
    LocalHomotopy.SemiSimple X :=
  semiSimple_of_euler isCompact_closure_singleton_of_meta_countablyMetacompact
    NetworkMultiplicity.abelian

/-- The semilocal criterion with finitely generated fundamental group. -/
theorem meta_abelian_semiSimple_of_fg_pi [PathPreconnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] : LocalHomotopy.SemiSimple X :=
  semiSimple_of_fg_pi isCompact_closure_singleton_of_meta_countablyMetacompact
    NetworkMultiplicity.abelian

end Abelian

section Torsion

variable [TorsionHomeomorphismGroup X]

/-- Asphericity when every homeomorphism is periodic. -/
theorem meta_torsion_aspherical : AsphericalSpace X :=
  aspherical isCompact_closure_singleton_of_meta_countablyMetacompact NetworkMultiplicity.torsion

/-- All fundamental groups are torsion-free. -/
theorem meta_torsion_torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace X :=
  torsionFreeFundamentalGroup isCompact_closure_singleton_of_meta_countablyMetacompact
    NetworkMultiplicity.torsion

/-- Integral homology is torsion-free. -/
theorem meta_torsion_torsionFreeHomology : TorsionFreeHomologySpace X :=
  torsionFreeHomology isCompact_closure_singleton_of_meta_countablyMetacompact
    NetworkMultiplicity.torsion

/-- Trivial first homology forces finite fundamental groups. -/
theorem meta_torsion_finite_of_trivial [TrivialFirstHomologySpace X] :
    FiniteFundamentalGroupSpace X :=
  finite_of_trivial isCompact_closure_singleton_of_meta_countablyMetacompact
    NetworkMultiplicity.torsion

/-- Finite generation of homology excludes arbitrarily small essential loops. -/
theorem meta_torsion_semiSimple_of_fg_homology [FinitelyGeneratedHomologySpace X] :
    LocalHomotopy.SemiSimple X :=
  semiSimple_of_fg_homology isCompact_closure_singleton_of_meta_countablyMetacompact
    NetworkMultiplicity.torsion

/-- The semilocal criterion with Euler characteristic zero. -/
theorem meta_torsion_semiSimple_of_euler [EulerCharacteristicZeroSpace X] :
    LocalHomotopy.SemiSimple X :=
  semiSimple_of_euler isCompact_closure_singleton_of_meta_countablyMetacompact
    NetworkMultiplicity.torsion

/-- The semilocal criterion with finitely generated fundamental group. -/
theorem meta_torsion_semiSimple_of_fg_pi [PathPreconnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] : LocalHomotopy.SemiSimple X :=
  semiSimple_of_fg_pi isCompact_closure_singleton_of_meta_countablyMetacompact
    NetworkMultiplicity.torsion

end Torsion

end MetaLindelof

end TopologyByExample.SmallClassRetraction
