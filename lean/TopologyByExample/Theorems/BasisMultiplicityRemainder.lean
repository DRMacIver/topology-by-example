/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicityFinite
public import TopologyByExample.Theorems.BasisMultiplicityProducts

/-!
# Extending bases across a small remainder

Pointwise bounds survive a countable remainder when the subspace is
open and neighbourhood bases at the omitted points are countable.
A finite remainder and least neighbourhoods suffice for point-finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

namespace BasisMultiplicity

/-- A finite remainder does not affect finiteness of the topology. -/
theorem finite_opens_iff (hf : IsInducing f) (he : (range f)ᶜ.Finite) :
    Finite (Opens Y) ↔ Finite (Opens X) := by
  let g : Opens Y → Opens X := fun U ↦ ⟨_, U.isOpen.preimage hf.continuous⟩
  constructor
  · intro h
    refine Finite.of_surjective g fun U ↦ ?_
    obtain ⟨V, hv, heq⟩ := hf.isOpen_iff.mp U.isOpen
    exact ⟨⟨V, hv⟩, SetLike.coe_injective heq⟩
  · intro h
    have := he.to_subtype
    let k : Opens Y → Opens X × Set ↥((range f)ᶜ : Set Y) :=
      fun U ↦ (g U, {z | (z : Y) ∈ U})
    refine Finite.of_injective k fun U V huv ↦ ?_
    ext y
    by_cases hy : y ∈ range f
    · obtain ⟨x, rfl⟩ := hy
      exact SetLike.ext_iff.mp (congrArg Prod.fst huv) x
    exact Set.ext_iff.mp (congrArg Prod.snd huv) ⟨y, hy⟩

/-- Extend a basis by open sets furnishing a local basis off an open subspace. -/
theorem extend {B : Set (Set X)} {C : Set (Set Y)} (hf : IsOpenEmbedding f)
    (hb : IsTopologicalBasis B) (ho : ∀ V ∈ C, IsOpen V)
    (hc : ∀ p ∉ range f, ∀ U : Set Y, p ∈ U → IsOpen U → ∃ V ∈ C, p ∈ V ∧ V ⊆ U) :
    IsTopologicalBasis (Set.image f '' B ∪ C) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro V (⟨U, hu, rfl⟩ | hv)
    · exact hf.isOpenMap _ (hb.isOpen hu)
    · exact ho V hv
  · intro p U hp hu
    by_cases h : p ∈ range f
    · obtain ⟨x, rfl⟩ := h
      obtain ⟨V, hv, hx, hs⟩ := hb.exists_subset_of_mem_open
        (show x ∈ f ⁻¹' U from hp) (hu.preimage hf.continuous)
      exact ⟨_, Or.inl (mem_image_of_mem _ hv), mem_image_of_mem _ hx, image_subset_iff.mpr hs⟩
    obtain ⟨V, hv, hx, hs⟩ := hc p h U hp hu
    exact ⟨V, Or.inr hv, hx, hs⟩

/-- An injection preserves multiplicity at points. -/
theorem Limited.image {B : Set (Set X)} {b : Bound} (h : Limited .point b B)
    (hf : Function.Injective f) : Limited .point b (Set.image f '' B) := by
  apply point_iff.mpr
  intro y
  by_cases hy : y ∈ range f
  · obtain ⟨x, rfl⟩ := hy
    refine (point_iff.mp h x).image_subset (Set.image f) ?_
    rintro _ ⟨⟨U, hu, rfl⟩, z, hz, he⟩
    exact ⟨U, ⟨hu, hf he ▸ hz⟩, rfl⟩
  have he : {U ∈ Set.image f '' B | y ∈ U} = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    rintro _ ⟨⟨U, _, rfl⟩, z, _, rfl⟩
    exact hy (mem_range_self z)
  rw [he]
  cases b <;> simp [Bound.Holds]

/-- A singleton family obeys every pointwise bound. -/
theorem limited_singleton (b : Bound) (U : Set Y) : Limited .point b {U} := by
  refine point_iff.mpr fun y ↦ ?_
  have hs : {V ∈ ({U} : Set (Set Y)) | y ∈ V} ⊆ {U} := fun _ h ↦ h.1
  cases b with
  | one => exact (subsingleton_singleton).anti hs
  | finite => exact (finite_singleton U).subset hs
  | countable => exact (countable_singleton U).mono hs

/-- New basic neighbourhoods can be chosen simultaneously at all omitted points. -/
theorem extend_by_range [FirstCountableTopology Y] {B : Set (Set X)}
    (hb : IsTopologicalBasis B) (hf : IsOpenEmbedding f) :
    ∃ V : ↥((range f)ᶜ : Set Y) × ℕ → Set Y, IsTopologicalBasis (Set.image f '' B ∪ range V) := by
  let E := (range f)ᶜ
  choose W hw using fun y : E ↦ (𝓝 (y : Y)).exists_antitone_basis
  let V : E × ℕ → Set Y := fun p ↦ interior (W p.1 p.2)
  refine ⟨V, ?_⟩
  refine extend hf hb (forall_mem_range.mpr fun _ ↦ isOpen_interior) ?_
  intro p hp U hpu hu
  let z : E := ⟨p, hp⟩
  obtain ⟨n, _, hn⟩ := (hw z).toHasBasis.mem_iff.mp (hu.mem_nhds hpu)
  exact ⟨_, mem_range_self (f := V) (z, n),
      mem_interior_iff_mem_nhds.mpr ((hw z).toHasBasis.mem_of_mem trivial),
      interior_subset.trans hn⟩

/-- Extend second countability across a countable remainder. -/
theorem extend_second [FirstCountableTopology Y] [SecondCountableTopology X]
    (hf : IsOpenEmbedding f) (he : (range f)ᶜ.Countable) : SecondCountableTopology Y := by
  have := he.to_subtype
  obtain ⟨B, hc, -, hb⟩ := exists_countable_basis X
  obtain ⟨V, hv⟩ := extend_by_range hb hf
  exact hv.secondCountableTopology ((hc.image _).union (countable_range V))

/-- Countably many pointwise bounded families extend across a countable remainder. -/
theorem HasBase.extend_countable [FirstCountableTopology Y] {b : Bound}
    (h : HasBase ℕ .point b X) (hf : IsOpenEmbedding f) (he : (range f)ᶜ.Countable) :
    HasBase ℕ .point b Y := by
  obtain ⟨B, hb, hl⟩ := h
  have := he.to_subtype
  let E := (range f)ᶜ
  obtain ⟨V, hc⟩ := extend_by_range hb hf
  let D : ℕ ⊕ (E × ℕ) → Set (Set Y) :=
    Sum.elim (fun n ↦ Set.image f '' B n) fun p ↦ {V p}
  obtain ⟨s, hs⟩ := exists_surjective_nat (ℕ ⊕ (E × ℕ))
  refine HasBase.reindex (ι := ℕ ⊕ (E × ℕ)) ⟨D, ?_, ?_⟩ hs
  · convert hc using 1
    rw [image_iUnion]
    ext U
    constructor
    · intro h
      obtain ⟨n | p, hu⟩ := mem_iUnion.mp h
      · exact Or.inl (mem_iUnion.mpr ⟨n, hu⟩)
      · exact Or.inr ⟨p, (show U = V p from hu).symm⟩
    · rintro (h | ⟨p, rfl⟩)
      · obtain ⟨n, hu⟩ := mem_iUnion.mp h
        exact mem_iUnion.mpr ⟨Sum.inl n, hu⟩
      · exact mem_iUnion.mpr ⟨Sum.inr p, mem_singleton _⟩
  · rintro (n | p)
    · exact (hl n).image hf.injective
    · exact limited_singleton _ _

end BasisMultiplicity

open BasisMultiplicity

/-- Extending a point-finite basis across a finite remainder. -/
theorem HasPointFiniteBase.extend [AlexandrovDiscrete Y] (h : HasPointFiniteBase X)
    (hf : IsOpenEmbedding f) (he : (range f)ᶜ.Finite) : HasPointFiniteBase Y := by
  obtain ⟨B, hb, hl⟩ := h
  refine ⟨_, BasisMultiplicity.extend (C := (fun y ↦ nhdsKer {y}) '' (range f)ᶜ) hf hb ?_ ?_, ?_⟩
  · rintro _ ⟨_, _, rfl⟩
    exact isOpen_nhdsKer
  · intro y hy U hu ho
    exact ⟨_, mem_image_of_mem _ hy, subset_nhdsKer (mem_singleton y),
      nhdsKer_minimal (singleton_subset_iff.mpr hu) ho⟩
  · intro y
    have hm : Limited .point .finite B := point_iff.mpr hl
    have hh : {U ∈ Set.image f '' B | y ∈ U}.Finite :=
      point_iff.mp (hm.image hf.injective) y
    refine (hh.union (he.image (fun y ↦ nhdsKer {y}))).subset ?_
    rintro U ⟨hu | hu, hy⟩
    · exact Or.inl ⟨hu, hy⟩
    · exact Or.inr hu

end TopologyByExample
