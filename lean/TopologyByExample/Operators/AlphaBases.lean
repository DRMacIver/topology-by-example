/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.NowhereDenseRefinement
public import TopologyByExample.Theorems.BasisMultiplicityDiscrete
public import TopologyByExample.Theorems.WeaklySigmaDiscrete
import TopologyByExample.Theorems.BasisMultiplicityProducts

/-!
# Discrete layers in the nowhere dense refinement

Where isolated points are dense and the space is σ-discrete, a basis
for the α-topology may be built by retaining the isolated points and
one discrete layer at a time in each basic open set. This works for
all the local and pointwise multiplicity bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NowhereDenseRefinement

open BasisMultiplicity

variable {X : Type*} [TopologicalSpace X]

/-- Discrete layers stay discrete. -/
theorem sigmaDiscrete [SigmaDiscreteSpace X] :
    SigmaDiscreteSpace (NowhereDenseRefinement X) :=
  .of_injective continuous_forget forget.injective

/-- Closed discrete layers stay closed and discrete. -/
theorem sigmaClosedDiscrete [SigmaClosedDiscreteSpace X] :
    SigmaClosedDiscreteSpace (NowhereDenseRefinement X) :=
  .of_injective continuous_forget forget.injective

/-- Closed initial segments stay closed. -/
theorem weaklySigmaDiscrete [WeaklySigmaDiscreteSpace X] :
    WeaklySigmaDiscreteSpace (NowhereDenseRefinement X) :=
  .of_injective continuous_forget forget.injective

/-- An isolated point of the original space cannot be deleted in a basic difference. -/
theorem isolated_not_mem {x : X} (hx : IsOpen ({x} : Set X)) {E : Set X}
    (he : IsNowhereDense E) : x ∉ E := by
  have hd : Dense (closure E)ᶜ := interior_eq_empty_iff_dense_compl.mp he
  exact fun h ↦ hd.mem_of_isOpen_singleton hx (subset_closure h)

variable [SigmaDiscreteSpace X]

/-- Shrink the basis one discrete layer at a time, always retaining the isolated points. -/
theorem basisLayers {t : Test} {b : Bound} (hi : DenseIsolatedPoints X)
    (hb : HasBase ℕ t b X) : HasBase ℕ t b (NowhereDenseRefinement X) := by
  obtain ⟨D, hc, hd⟩ := SigmaDiscreteSpace.out (X := X)
  obtain ⟨B, hb, hl⟩ := hb
  let I := {x : X | IsOpen ({x} : Set X)}
  let F (n : ℕ) (U : Set X) := forget ⁻¹' (U ∩ (I ∪ D n))
  let C (p : ℕ × ℕ) := F p.2 '' B p.1
  obtain ⟨s, hs⟩ := exists_surjective_nat (ℕ × ℕ)
  refine HasBase.reindex (ι := ℕ × ℕ) ⟨C, ?_, ?_⟩ hs
  · apply isTopologicalBasis_of_isOpen_of_nhds
    · intro W hw
      obtain ⟨⟨m, n⟩, U, hu, rfl⟩ := mem_iUnion.mp hw
      have hnd := hi.nowhereDense_compl (show Dense (I ∪ D n) from
        Dense.mono (s₁ := I) subset_union_left hi)
      have ho := hb.isOpen (mem_iUnion.mpr ⟨m, hu⟩)
      simpa only [Set.sdiff_compl] using
        IdealRefinement.isOpen_diff (J := nowhereDenseIdeal X) ho hnd
    intro x W hx hw
    obtain ⟨U, hu, hxU, E, he, hm⟩ := IdealRefinement.isOpen_iff.mp hw x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hc.symm.subset (mem_univ (forget x)))
    obtain ⟨V, hv, hV⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hd n) (forget x) hn
    have hxV : forget x ∈ V := (hV.symm.subset (mem_singleton _)).1
    obtain ⟨A, ha, hxa, hA⟩ := hb.mem_nhds_iff.mp ((hu.inter hv).mem_nhds ⟨hxU, hxV⟩)
    obtain ⟨m, hmB⟩ := mem_iUnion.mp ha
    refine ⟨F n A, mem_iUnion.mpr ⟨(m, n), mem_image_of_mem _ hmB⟩,
      ⟨hxa, .inr hn⟩, ?_⟩
    rintro y ⟨hy, hyi | hyd⟩
    · exact hm (show forget y ∈ U \ E from ⟨(hA hy).1, isolated_not_mem hyi he⟩)
    have heq : forget y = forget x := hV.subset ⟨(hA hy).2, hyd⟩
    exact forget.injective heq ▸ hx
  rintro ⟨m, n⟩ x
  obtain ⟨V, hv, hm⟩ := hl m (forget x)
  refine ⟨forget ⁻¹' V, ?_, hm.image_subset (F n) ?_⟩
  · cases t with
    | point => exact hv
    | neighbourhood => exact continuous_forget.continuousAt.preimage_mem_nhds hv
  rintro _ ⟨⟨U, hu, rfl⟩, y, hy, h'y⟩
  exact ⟨U, ⟨hu, forget y, hy.1, h'y⟩, rfl⟩

/-- Preservation of a σ-discrete base. -/
theorem sigmaDiscreteBase (hi : DenseIsolatedPoints X) [hb : SigmaDiscreteBase X] :
    SigmaDiscreteBase (NowhereDenseRefinement X) :=
  BasisMultiplicity.sigmaDiscrete.mpr (basisLayers hi (BasisMultiplicity.sigmaDiscrete.mp hb))

/-- Preservation of a σ-locally finite base. -/
theorem sigmaLocallyFiniteBase (hi : DenseIsolatedPoints X) [hb : SigmaLocallyFiniteBase X] :
    SigmaLocallyFiniteBase (NowhereDenseRefinement X) :=
  sigmaLocallyFinite.mpr (basisLayers hi (sigmaLocallyFinite.mp hb))

/-- Preservation of a σ-locally countable base. -/
theorem sigmaLocallyCountableBase (hi : DenseIsolatedPoints X)
    (hb : HasSigmaLocallyCountableBase X) :
    HasSigmaLocallyCountableBase (NowhereDenseRefinement X) :=
  sigmaLocallyCountable.mpr (basisLayers hi (sigmaLocallyCountable.mp hb))

/-- Preservation of a σ-disjoint base. -/
theorem sigmaDisjointBase (hi : DenseIsolatedPoints X) (hb : HasSigmaDisjointBase X) :
    HasSigmaDisjointBase (NowhereDenseRefinement X) :=
  sigmaDisjoint.mpr (basisLayers hi (sigmaDisjoint.mp hb))

/-- Preservation of a σ-point-finite base. -/
theorem sigmaPointFiniteBase (hi : DenseIsolatedPoints X) (hb : HasSigmaPointFiniteBase X) :
    HasSigmaPointFiniteBase (NowhereDenseRefinement X) :=
  sigmaPointFinite.mpr (basisLayers hi (sigmaPointFinite.mp hb))

end TopologyByExample.NowhereDenseRefinement
