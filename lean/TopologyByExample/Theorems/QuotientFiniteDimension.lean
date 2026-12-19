/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.QuotientCardinality
public import TopologyByExample.Theorems.VectorQuotient
import all TopologyByExample.Theorems.NetworkMultiplicity
import TopologyByExample.Theorems.RadialDense
import TopologyByExample.Theorems.TupleCardinality

/-!
# Finite covering dimension and the Kolmogorov quotient

Radiality and countable π-character are insensitive to multiplicities.
Under R₀ the quotient is T₁, so finite-dimensional bounds on its cardinality
control the number of indistinguishability classes.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set TopologicalSpace SeparationQuotient
open Cardinal hiding mk univ

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Radiality pulls back along any map inducing the topology. -/
theorem RadialSpace.of_isInducing {Y : Type*} [TopologicalSpace Y] [RadialSpace Y]
    {f : X → Y} (hf : Topology.IsInducing f) : RadialSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  rw [hf.closure_eq_preimage_closure_image] at hx
  obtain ⟨S, _, _, _, hs, ht⟩ := RadialSpace.out (f '' A) (f x) hx
  choose g hg he using fun s : S ↦ show ∃ a ∈ A, f a = s.val from hs s.property
  refine exists_wellOrdered_subset_of_net hg (hf.tendsto_nhds_iff.mpr ?_)
  rwa [show f ∘ g = Subtype.val from funext he]

namespace KolmogorovQuotient

/-- A space is radial precisely when its Kolmogorov quotient is radial. -/
theorem radialSpace_iff : RadialSpace (SeparationQuotient X) ↔ RadialSpace X :=
  ⟨fun _ ↦ RadialSpace.of_isInducing isInducing_mk,
    fun _ ↦ RadialSpace.of_isInducing isInducing_mkSection⟩

/-- Local π-bases pass both ways between a space and its Kolmogorov quotient. -/
theorem countablePiCharacter_iff :
    CountablePiCharacter (SeparationQuotient X) ↔ CountablePiCharacter X := by
  constructor
  · intro h
    refine ⟨fun x ↦ ?_⟩
    obtain ⟨B, ⟨hb, hr⟩, hc⟩ := h.out (mk x)
    refine ⟨(mk ⁻¹' ·) '' B, ⟨?_, ?_⟩, hc.image _⟩
    · rintro _ ⟨V, hv, rfl⟩
      exact ⟨(hb V hv).1.preimage continuous_mk, (hb V hv).2.preimage surjective_mk⟩
    intro U ho hx
    obtain ⟨V, hv, hs⟩ := hr (mk '' U) (isOpenMap_mk U ho) (mem_image_of_mem _ hx)
    exact ⟨_, mem_image_of_mem _ hv, (preimage_mono hs).trans_eq (preimage_image_mk_open ho)⟩
  · intro h
    refine ⟨fun q ↦ ?_⟩
    obtain ⟨x, rfl⟩ := surjective_mk q
    obtain ⟨B, ⟨hb, hr⟩, hc⟩ := h.out x
    refine ⟨(mk '' ·) '' B, ⟨?_, ?_⟩, hc.image _⟩
    · rintro _ ⟨V, hv, rfl⟩
      exact ⟨isOpenMap_mk _ (hb V hv).1, (hb V hv).2.image _⟩
    intro U ho hx
    obtain ⟨V, hv, hs⟩ := hr _ (ho.preimage continuous_mk) hx
    exact ⟨_, mem_image_of_mem _ hv, image_subset_iff.mpr hs⟩

end KolmogorovQuotient

namespace QuotientFiniteDimension

open KolmogorovQuotient

variable [R0Space X] [FiniteDimensionalSpace X]

omit [R0Space X] [FiniteDimensionalSpace X] in
private theorem small_density (hd : Cardinals.density X ≤ 𝔠) :
    Cardinals.density (SeparationQuotient X) ≤ 𝔠 :=
  (Cardinals.density_le_of_continuous_surjective continuous_mk surjective_mk).trans hd

/-- A small dense set bounds the number of classes in a sequential space. -/
theorem sequential [SequentialSpace X] (hd : Cardinals.density X ≤ 𝔠) :
    #(SeparationQuotient X) ≤ 𝔠 := by
  have := finiteDimensional_iff.mpr (inferInstance : FiniteDimensionalSpace X)
  have : T1Space (SeparationQuotient X) := t1Space_iff.mpr inferInstance
  have : SequentialSpace (SeparationQuotient X) := isQuotientMap_mk.sequentialSpace
  exact TupleCardinality.sequential (small_density hd)

/-- A countably tight space of small density has at most two to the continuum classes. -/
theorem tight [CountablyTightSpace X] (hd : Cardinals.density X ≤ 𝔠) :
    #(SeparationQuotient X) ≤ 2 ^ 𝔠 := by
  have := finiteDimensional_iff.mpr (inferInstance : FiniteDimensionalSpace X)
  have : T1Space (SeparationQuotient X) := t1Space_iff.mpr inferInstance
  have := countablyTightSpace_iff.mpr (inferInstance : CountablyTightSpace X)
  exact TupleCardinality.tight (small_density hd)

/-- Countable π-character also gives the power bound. -/
theorem local_pi [CountablePiCharacter X] (hd : Cardinals.density X ≤ 𝔠) :
    #(SeparationQuotient X) ≤ 2 ^ 𝔠 := by
  have := finiteDimensional_iff.mpr (inferInstance : FiniteDimensionalSpace X)
  have : T1Space (SeparationQuotient X) := t1Space_iff.mpr inferInstance
  have := countablePiCharacter_iff.mpr (inferInstance : CountablePiCharacter X)
  exact TupleCardinality.local_pi (small_density hd)

/-- In the radial case the bound from countable π-character improves to the continuum. -/
theorem radial [RadialSpace X] [CountablePiCharacter X] (hd : Cardinals.density X ≤ 𝔠) :
    #(SeparationQuotient X) ≤ 𝔠 := by
  have := finiteDimensional_iff.mpr (inferInstance : FiniteDimensionalSpace X)
  have : T1Space (SeparationQuotient X) := t1Space_iff.mpr inferInstance
  have := countablePiCharacter_iff.mpr (inferInstance : CountablePiCharacter X)
  have := radialSpace_iff.mpr (inferInstance : RadialSpace X)
  exact RadialDense.dimension (small_density hd)

/-- Countable local bases give a weight bound regardless of multiplicities. -/
theorem weight [FirstCountableTopology X] (hd : Cardinals.density X ≤ 𝔠) :
    WeightAtMostContinuum X :=
  QuotientWeight.weight_of_card (sequential hd)

open QuotientCardinality

section Sequential

variable [SequentialSpace X]

/-- The sequential bound under a torsion homeomorphism group. -/
theorem sequential_torsion [TorsionHomeomorphismGroup X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum (sequential hd)
    NetworkMultiplicity.torsion

/-- The sequential bound under commuting homeomorphisms. -/
theorem sequential_abelian [AbelianHomeomorphismGroup X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum (sequential hd)
    NetworkMultiplicity.abelian

/-- The sequential bound under countably many homeomorphisms. -/
theorem sequential_countable [CountableHomeomorphismGroup X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum (sequential hd)
    NetworkMultiplicity.countable

/-- The sequential bound under local countability. -/
theorem sequential_local [LocallyCountableSpace X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum (sequential hd)
    FibreRecognition.countable_fibre

/-- The sequential bound under countable dispersion. -/
theorem sequential_dispersion [HasCountableDispersionSet X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum (sequential hd)
    NetworkMultiplicity.dispersion

end Sequential

section Tight

variable [CountablyTightSpace X]

/-- The tightness bound under a torsion homeomorphism group. -/
theorem tight_torsion [TorsionHomeomorphismGroup X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 2 ^ 𝔠 :=
  lift_bound (aleph0_le_continuum.trans (cantor 𝔠).le) (tight hd)
    NetworkMultiplicity.torsion

/-- The tightness bound under commuting homeomorphisms. -/
theorem tight_abelian [AbelianHomeomorphismGroup X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 2 ^ 𝔠 :=
  lift_bound (aleph0_le_continuum.trans (cantor 𝔠).le) (tight hd)
    NetworkMultiplicity.abelian

/-- The tightness bound under countably many homeomorphisms. -/
theorem tight_countable [CountableHomeomorphismGroup X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 2 ^ 𝔠 :=
  lift_bound (aleph0_le_continuum.trans (cantor 𝔠).le) (tight hd)
    NetworkMultiplicity.countable

/-- The tightness bound under local countability. -/
theorem tight_local [LocallyCountableSpace X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 2 ^ 𝔠 :=
  lift_bound (aleph0_le_continuum.trans (cantor 𝔠).le) (tight hd)
    FibreRecognition.countable_fibre

/-- The tightness bound under countable dispersion. -/
theorem tight_dispersion [HasCountableDispersionSet X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 2 ^ 𝔠 :=
  lift_bound (aleph0_le_continuum.trans (cantor 𝔠).le) (tight hd)
    NetworkMultiplicity.dispersion

/-- The tightness bound under no nontrivial convergent sequences. -/
theorem tight_sequence (hd : Cardinals.density X ≤ 𝔠)
    (hs : ¬ HasNontrivialConvergentSequence X) :
    #X ≤ 2 ^ 𝔠 :=
  lift_bound (aleph0_le_continuum.trans (cantor 𝔠).le) (tight hd)
    (NetworkMultiplicity.sequence hs)

end Tight

section LocalPi

variable [CountablePiCharacter X]

/-- The π-character bound under a torsion homeomorphism group. -/
theorem local_pi_torsion [TorsionHomeomorphismGroup X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 2 ^ 𝔠 :=
  lift_bound (aleph0_le_continuum.trans (cantor 𝔠).le) (local_pi hd)
    NetworkMultiplicity.torsion

/-- The π-character bound under commuting homeomorphisms. -/
theorem local_pi_abelian [AbelianHomeomorphismGroup X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 2 ^ 𝔠 :=
  lift_bound (aleph0_le_continuum.trans (cantor 𝔠).le) (local_pi hd)
    NetworkMultiplicity.abelian

/-- The π-character bound under countably many homeomorphisms. -/
theorem local_pi_countable [CountableHomeomorphismGroup X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 2 ^ 𝔠 :=
  lift_bound (aleph0_le_continuum.trans (cantor 𝔠).le) (local_pi hd)
    NetworkMultiplicity.countable

/-- The π-character bound under local countability. -/
theorem local_pi_local [LocallyCountableSpace X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 2 ^ 𝔠 :=
  lift_bound (aleph0_le_continuum.trans (cantor 𝔠).le) (local_pi hd)
    FibreRecognition.countable_fibre

/-- The π-character bound under countable dispersion. -/
theorem local_pi_dispersion [HasCountableDispersionSet X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 2 ^ 𝔠 :=
  lift_bound (aleph0_le_continuum.trans (cantor 𝔠).le) (local_pi hd)
    NetworkMultiplicity.dispersion

/-- The π-character bound under no nontrivial convergent sequences. -/
theorem local_pi_sequence (hd : Cardinals.density X ≤ 𝔠)
    (hs : ¬ HasNontrivialConvergentSequence X) :
    #X ≤ 2 ^ 𝔠 :=
  lift_bound (aleph0_le_continuum.trans (cantor 𝔠).le) (local_pi hd)
    (NetworkMultiplicity.sequence hs)

end LocalPi

section Radial

variable [RadialSpace X] [CountablePiCharacter X]

/-- The radial bound under a torsion homeomorphism group. -/
theorem radial_torsion [TorsionHomeomorphismGroup X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum (radial hd)
    NetworkMultiplicity.torsion

/-- The radial bound under commuting homeomorphisms. -/
theorem radial_abelian [AbelianHomeomorphismGroup X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum (radial hd)
    NetworkMultiplicity.abelian

/-- The radial bound under countably many homeomorphisms. -/
theorem radial_countable [CountableHomeomorphismGroup X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum (radial hd)
    NetworkMultiplicity.countable

/-- The radial bound under local countability. -/
theorem radial_local [LocallyCountableSpace X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum (radial hd)
    FibreRecognition.countable_fibre

/-- The radial bound under countable dispersion. -/
theorem radial_dispersion [HasCountableDispersionSet X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum (radial hd)
    NetworkMultiplicity.dispersion

/-- The radial bound under no nontrivial convergent sequences. -/
theorem radial_sequence (hd : Cardinals.density X ≤ 𝔠)
    (hs : ¬ HasNontrivialConvergentSequence X) :
    #X ≤ 𝔠 :=
  lift_bound aleph0_le_continuum (radial hd)
    (NetworkMultiplicity.sequence hs)

end Radial

end QuotientFiniteDimension

end TopologyByExample
