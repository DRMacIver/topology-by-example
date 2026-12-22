/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreRecognition
public import TopologyByExample.Theorems.DescendingSpecializations
public import TopologyByExample.Theorems.DimensionSpecializations
public import TopologyByExample.Theorems.MinimalCompact
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.Connectedness
import all TopologyByExample.Theorems.NetworkMultiplicity

/-!
# Small closed classes from countable dimension

A countably metacompact space has a closed class of indistinguishable points
in each point closure if it is countable-dimensional or lacks an injective
convergent sequence. With countable classes, pseudonormality allows shrinking
neighbourhoods of these classes to obtain compact neighbourhood closures.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set Topology SeparationQuotient

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Countable dimension pulls back along a map which induces the topology. -/
theorem CountableDimensionalSpace.of_isInducing {Y : Type*} [TopologicalSpace Y]
    [CountableDimensionalSpace Y] {f : X → Y} (hf : IsInducing f) :
    CountableDimensionalSpace X := by
  obtain ⟨A, hc, hz⟩ := CountableDimensionalSpace.out (X := Y)
  refine ⟨fun n ↦ f ⁻¹' A n, ?_, fun n ↦ ?_⟩
  · rw [← preimage_iUnion, hc, preimage_univ]
  have := hz n
  let g : f ⁻¹' A n → A n := fun x ↦ ⟨f x.val, x.property⟩
  have hg : IsInducing (Subtype.val ∘ g) := hf.comp IsInducing.subtypeVal
  exact zeroDimensionalSpace_of_isInducing (f := g)
    (IsInducing.of_comp (hf.continuous.comp continuous_subtypeVal |>.subtype_mk _)
      continuous_subtypeVal hg)

/-- The Kolmogorov quotient has countable dimension precisely when the space does. -/
theorem KolmogorovQuotient.countableDimensional_iff :
    CountableDimensionalSpace (SeparationQuotient X) ↔ CountableDimensionalSpace X :=
  ⟨fun _ ↦ CountableDimensionalSpace.of_isInducing isInducing_mk,
    fun _ ↦ CountableDimensionalSpace.of_isInducing KolmogorovQuotient.isInducing_mkSection⟩

namespace MinimalCompact

open KolmogorovQuotient

variable [CountablyMetacompactSpace X]

/-- A closed class in each singleton closure, with no bound on its cardinality. -/
theorem closedClass (h : CountableDimensionalSpace X ∨ ¬ HasNontrivialConvergentSequence X)
    (x : X) : ∃ y ∈ closure ({x} : Set X), ∀ z ∈ closure ({y} : Set X), Inseparable z y := by
  have := KolmogorovQuotient.countablyMetacompactSpace_iff.mpr
    (inferInstance : CountablyMetacompactSpace X)
  have hp : ∃ p, IsClosed ({p} : Set (SeparationQuotient X)) ∧ p ∈ closure {mk x} := by
    rcases h with hd | hs
    · have := countableDimensional_iff.mpr hd
      exact closedPoint_of_countablyMetacompact_countableDimensional _
    refine closedPoint_of_countablyMetacompact_noSequence (fun hh ↦ hs ?_) _
    obtain ⟨f, p, hi, ht⟩ := hh.out
    exact ⟨mkSection ∘ f, mkSection p, mkSection_injective.comp hi,
      (continuous_mkSection.tendsto p).comp ht⟩
  obtain ⟨p, hc, hp⟩ := hp
  obtain ⟨y, rfl⟩ := surjective_mk p
  refine ⟨y, ?_, fun z hz ↦ mk_eq_mk.mp ?_⟩
  · rwa [isInducing_mk.closure_eq_preimage_closure_image, image_singleton, mem_preimage]
  rw [isInducing_mk.closure_eq_preimage_closure_image, image_singleton,
    hc.closure_eq, mem_preimage] at hz
  exact hz

/-- Countable multiplicity turns a closed class into a countable closed test set. -/
theorem small_of_closedClass
    (h : CountableDimensionalSpace X ∨ ¬ HasNontrivialConvergentSequence X)
    (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) : SmallClasses X := by
  intro x
  obtain ⟨y, hy, hi⟩ := closedClass h x
  exact ⟨y, hy, (hf y).mono (fun z hz ↦ hi z hz), hi⟩

variable [PseudonormalSpace X]

/-- Weak local compactness under the T₀ axiom in countable dimension. -/
theorem weak_dim_t0 [WeaklyLocallyCompactSpace X]
    [CountableDimensionalSpace X] [T0Space X] :
    LocallyRelativelyCompactSpace X :=
  weak (small_of_closedClass (.inl inferInstance)
    (fun x ↦ (countable_singleton x).mono fun _ h ↦ (show Inseparable _ x from h).eq))

/-- Core compactness under the T₀ axiom in countable dimension. -/
theorem core_dim_t0 [CoreCompactSpace X]
    [CountableDimensionalSpace X] [T0Space X] :
    LocallyRelativelyCompactSpace X :=
  core (small_of_closedClass (.inl inferInstance)
    (fun x ↦ (countable_singleton x).mono fun _ h ↦ (show Inseparable _ x from h).eq))

/-- Weak local compactness under a torsion homeomorphism group in countable dimension. -/
theorem weak_dim_torsion [WeaklyLocallyCompactSpace X]
    [CountableDimensionalSpace X] [TorsionHomeomorphismGroup X] :
    LocallyRelativelyCompactSpace X :=
  weak (small_of_closedClass (.inl inferInstance)
    NetworkMultiplicity.torsion)

/-- Core compactness under a torsion homeomorphism group in countable dimension. -/
theorem core_dim_torsion [CoreCompactSpace X]
    [CountableDimensionalSpace X] [TorsionHomeomorphismGroup X] :
    LocallyRelativelyCompactSpace X :=
  core (small_of_closedClass (.inl inferInstance)
    NetworkMultiplicity.torsion)

/-- Weak local compactness under commuting homeomorphisms in countable dimension. -/
theorem weak_dim_abelian [WeaklyLocallyCompactSpace X]
    [CountableDimensionalSpace X] [AbelianHomeomorphismGroup X] :
    LocallyRelativelyCompactSpace X :=
  weak (small_of_closedClass (.inl inferInstance)
    NetworkMultiplicity.abelian)

/-- Core compactness under commuting homeomorphisms in countable dimension. -/
theorem core_dim_abelian [CoreCompactSpace X]
    [CountableDimensionalSpace X] [AbelianHomeomorphismGroup X] :
    LocallyRelativelyCompactSpace X :=
  core (small_of_closedClass (.inl inferInstance)
    NetworkMultiplicity.abelian)

/-- Weak local compactness under countably many homeomorphisms in countable dimension. -/
theorem weak_dim_countable [WeaklyLocallyCompactSpace X]
    [CountableDimensionalSpace X] [CountableHomeomorphismGroup X] :
    LocallyRelativelyCompactSpace X :=
  weak (small_of_closedClass (.inl inferInstance)
    NetworkMultiplicity.countable)

/-- Core compactness under countably many homeomorphisms in countable dimension. -/
theorem core_dim_countable [CoreCompactSpace X]
    [CountableDimensionalSpace X] [CountableHomeomorphismGroup X] :
    LocallyRelativelyCompactSpace X :=
  core (small_of_closedClass (.inl inferInstance)
    NetworkMultiplicity.countable)

/-- Weak local compactness under local countability in countable dimension. -/
theorem weak_dim_local [WeaklyLocallyCompactSpace X]
    [CountableDimensionalSpace X] [LocallyCountableSpace X] :
    LocallyRelativelyCompactSpace X :=
  weak (small_of_closedClass (.inl inferInstance)
    FibreRecognition.countable_fibre)

/-- Core compactness under local countability in countable dimension. -/
theorem core_dim_local [CoreCompactSpace X]
    [CountableDimensionalSpace X] [LocallyCountableSpace X] :
    LocallyRelativelyCompactSpace X :=
  core (small_of_closedClass (.inl inferInstance)
    FibreRecognition.countable_fibre)

/-- Weak local compactness under no injective convergent sequence. -/
theorem weak_dim_sequence [WeaklyLocallyCompactSpace X]
    (hs : ¬ HasNontrivialConvergentSequence X) :
    LocallyRelativelyCompactSpace X :=
  weak (small_of_closedClass (.inr hs)
    (NetworkMultiplicity.sequence hs))

/-- Core compactness under no injective convergent sequence. -/
theorem core_dim_sequence [CoreCompactSpace X]
    (hs : ¬ HasNontrivialConvergentSequence X) :
    LocallyRelativelyCompactSpace X :=
  core (small_of_closedClass (.inr hs)
    (NetworkMultiplicity.sequence hs))

end MinimalCompact

end TopologyByExample
