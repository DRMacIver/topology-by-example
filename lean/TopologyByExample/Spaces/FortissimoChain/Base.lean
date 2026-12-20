/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.SparseTwin033
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace

/-!
# A Scott chain above the Fortissimo space

A countable chain removes all isolated points and supplies a countable
π-base. The closed lower layer still detects failure of compact generation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.FortissimoChain

open FortissimoCardinalities

/-- The lower layer, with its point of uncountable character. -/
abbrev Lower := Fortissimo AlephOne

/-- The two layers. -/
inductive Point
  /-- A point of the Fortissimo space. -/
  | lower (x : Lower)
  /-- A point of the chain. -/
  | upper (x : NatTopScottSpace)

open Point

instance : Nonempty Point := ⟨lower Fortissimo.point⟩

instance : TopologicalSpace Point where
  IsOpen U := IsOpen (lower ⁻¹' U) ∧ IsOpen (upper ⁻¹' U) ∧
    ∀ x, lower x ∈ U → ∀ y, upper y ∈ U
  isOpen_univ := ⟨isOpen_univ, isOpen_univ, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ h g := ⟨h.1.inter g.1, h.2.1.inter g.2.1,
    fun x hx y ↦ ⟨h.2.2 x hx.1 y, g.2.2 x hx.2 y⟩⟩
  isOpen_sUnion S h := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).2.1
    · rintro x ⟨U, hu, hx⟩ y
      exact ⟨U, hu, (h U hu).2.2 x hx y⟩

/-- The lower inclusion has closed image. -/
theorem lowerEmbedding : IsClosedEmbedding lower := by
  have hi : Function.Injective lower := fun _ _ h ↦ lower.inj h
  refine .of_continuous_injective_isClosedMap (continuous_def.mpr fun _ h ↦ h.1) hi ?_
  intro U h
  refine isOpen_compl_iff.mp ⟨?_, ?_, ?_⟩
  · rw [preimage_compl, preimage_image_eq _ hi]
    exact h.isOpen_compl
  · have he : upper ⁻¹' (lower '' U)ᶜ = univ := by ext; simp
    rw [he]
    exact isOpen_univ
  · intro x hx y
    simp

/-- The upper inclusion has open image. -/
theorem upperEmbedding : IsOpenEmbedding upper := by
  have hi : Function.Injective upper := fun _ _ h ↦ upper.inj h
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.2.1) hi ?_
  intro U h
  refine ⟨?_, ?_, ?_⟩
  · have he : lower ⁻¹' (upper '' U) = ∅ := by ext; simp
    rw [he]
    exact isOpen_empty
  · rwa [preimage_image_eq _ hi]
  · simp

/-- The layers cover the whole space. -/
theorem cover : range lower ∪ range upper = univ := by
  ext z
  cases z <;> simp

/-- Every upper point specialises to every lower point. -/
theorem upper_specializes_lower (x : NatTopScottSpace) (y : Lower) : upper x ⤳ lower y :=
  specializes_iff_forall_open.mpr fun _ h hy ↦ h.2.2 y hy x

/-- The lower points are exactly those with closed singleton. -/
theorem lower_iff (z : Point) : z ∈ range lower ↔ IsClosed {z} := by
  constructor
  · rintro ⟨x, rfl⟩
    simpa only [image_singleton] using lowerEmbedding.isClosedMap _ (isClosed_singleton (x := x))
  · intro h
    cases z with
    | lower x => exact mem_range_self _
    | upper x =>
      have hh := (upper_specializes_lower x Fortissimo.point).mem_closed h (mem_singleton _)
      cases hh

/-- The lower trace of every compact set is finite. -/
theorem finite_lower {K : Set Point} (h : IsCompact K) : (lower ⁻¹' K).Finite :=
  AnticompactSpace.finite_of_isCompact _ (lowerEmbedding.isCompact_preimage h)

/-- Every set with finite lower trace is compact. -/
theorem compact_of_finite_lower {K : Set Point} (h : (lower ⁻¹' K).Finite) : IsCompact K := by
  have eq : lower '' (lower ⁻¹' K) ∪ upper '' (upper ⁻¹' K) = K := by
    rw [image_preimage_eq_inter_range, image_preimage_eq_inter_range,
      ← inter_union_distrib_left, cover, inter_univ]
  rw [← eq]
  exact (h.isCompact.image lowerEmbedding.continuous).union
    ((NoetherianSpace.isCompact _).image upperEmbedding.continuous)

/-- Even arbitrary binary intersections of compact sets are compact. -/
theorem coherent : CoherentSpace Point :=
  ⟨fun _ _ h _ _ _ ↦ compact_of_finite_lower ((finite_lower h).subset
    (preimage_mono inter_subset_left))⟩

/-- The isolated ordinals in the lower layer are closed on every compact test
space, but not closed in the whole space. -/
theorem not_generated : ¬CompactlyGeneratedSpace Point := by
  intro h
  let A : Set Lower := {Fortissimo.point}ᶜ
  have hc : IsClosed (lower '' A) := by
    rw [CompactlyCoherentSpace.isClosed_iff]
    intro K hK
    have he : K ∩ lower '' A = lower '' ((lower ⁻¹' K) ∩ A) := by
      ext z
      constructor
      · rintro ⟨hz, x, hx, rfl⟩
        exact ⟨x, ⟨hz, hx⟩, rfl⟩
      · rintro ⟨x, ⟨hx, ha⟩, rfl⟩
        exact ⟨hx, x, ha, rfl⟩
    rw [← Subtype.preimage_coe_inter_self, inter_comm, he]
    exact (lowerEmbedding.isClosedMap _ ((finite_lower hK).inter_of_left A).isClosed).preimage_val
  have hh := hc.preimage lowerEmbedding.continuous
  rw [preimage_image_eq _ lowerEmbedding.injective] at hh
  have := alephOne_uncountable
  exact Fortissimo.not_isOpen_singleton_point (X := AlephOne) (isClosed_compl_iff.mp hh)

end TopologyByExample.FortissimoChain
