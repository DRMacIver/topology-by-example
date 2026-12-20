/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.UpperChain.Transfer

/-!
# A Scott chain above a space

The lower space is closed. Every neighbourhood of one of its points
contains the entire open upper space. A set is compact exactly when its
lower trace is compact.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.UpperChain

/-- Adjoin a chain above a space. -/
inductive Point (K : Type)
  /-- A point of the given space. -/
  | lower (x : K)
  /-- A point of the chain. -/
  | upper (x : NatTopScottSpace)

variable {K : Type}

local notation "ι₀" => Point.lower (K := K)
local notation "ι₁" => Point.upper (K := K)

instance : Nonempty (Point K) := ⟨ι₁ ⟨⊤⟩⟩

variable [TopologicalSpace K]

instance : TopologicalSpace (Point K) where
  IsOpen U := IsOpen (ι₀ ⁻¹' U) ∧ IsOpen (ι₁ ⁻¹' U) ∧
    ∀ x, ι₀ x ∈ U → ∀ y, ι₁ y ∈ U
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
theorem lowerEmbedding : IsClosedEmbedding ι₀ := by
  have hi : Function.Injective ι₀ := fun _ _ h ↦ Point.lower.inj h
  refine .of_continuous_injective_isClosedMap (continuous_def.mpr fun _ h ↦ h.1) hi ?_
  intro U h
  refine isOpen_compl_iff.mp ⟨?_, ?_, ?_⟩
  · rw [preimage_compl, preimage_image_eq _ hi]
    exact h.isOpen_compl
  · have he : ι₁ ⁻¹' (ι₀ '' U)ᶜ = univ := by ext; simp
    rw [he]
    exact isOpen_univ
  · intro x hx y
    simp

/-- The upper inclusion has open image. -/
theorem upperEmbedding : IsOpenEmbedding ι₁ := by
  have hi : Function.Injective ι₁ := fun _ _ h ↦ Point.upper.inj h
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.2.1) hi ?_
  intro U h
  refine ⟨?_, ?_, ?_⟩
  · have he : ι₀ ⁻¹' (ι₁ '' U) = ∅ := by ext; simp
    rw [he]
    exact isOpen_empty
  · rwa [preimage_image_eq _ hi]
  · simp

omit [TopologicalSpace K] in
/-- The two layers cover the space. -/
theorem cover : range ι₀ ∪ range ι₁ = univ := by
  ext z
  cases z <;> simp

/-- Every upper point specialises to every lower point. -/
theorem upper_specializes_lower (x : NatTopScottSpace) (y : K) : ι₁ x ⤳ ι₀ y :=
  specializes_iff_forall_open.mpr fun _ h hy ↦ h.2.2 y hy x

/-- The lower points are exactly those with closed singleton. -/
theorem lower_iff [Nonempty K] [T1Space K] (z : Point K) :
    z ∈ range ι₀ ↔ IsClosed {z} := by
  constructor
  · rintro ⟨x, rfl⟩
    simpa only [image_singleton] using lowerEmbedding.isClosedMap _ (isClosed_singleton (x := x))
  · intro h
    cases z with
    | lower x => exact mem_range_self _
    | upper x =>
      have hh := (upper_specializes_lower x (Classical.arbitrary K)).mem_closed h (mem_singleton _)
      cases hh

/-- Compactness is determined by the lower trace. -/
theorem compact_iff {A : Set (Point K)} : IsCompact A ↔ IsCompact (ι₀ ⁻¹' A) := by
  refine ⟨lowerEmbedding.isCompact_preimage, fun h ↦ ?_⟩
  have eq : ι₀ '' (ι₀ ⁻¹' A) ∪ ι₁ '' (ι₁ ⁻¹' A) = A := by
    rw [image_preimage_eq_inter_range, image_preimage_eq_inter_range,
      ← inter_union_distrib_left, cover, inter_univ]
  rw [← eq]
  exact (h.image lowerEmbedding.continuous).union
    ((NoetherianSpace.isCompact _).image upperEmbedding.continuous)

theorem compact [CompactSpace K] : CompactSpace (Point K) :=
  ⟨compact_iff.mpr isCompact_univ⟩

/-- Even intersections of arbitrary pairs of compact sets are compact. -/
theorem coherent [T2Space K] : CoherentSpace (Point K) := by
  refine ⟨fun _ _ h _ g _ ↦ compact_iff.mpr ?_⟩
  rw [preimage_inter]
  exact (compact_iff.mp h).inter_right (compact_iff.mp g).isClosed

/-- Compact tests detect both traces and the relation between them. -/
theorem generated [CompactSpace K] [T2Space K] : CompactlyGeneratedSpace (Point K) := by
  apply compactlyGeneratedSpace_of_isOpen
  intro U h
  refine ⟨h _ _ lowerEmbedding.continuous, CompactlyGeneratedSpace.isOpen' ?_,
    fun x hx y ↦ generalization_of_compact_tests h (upper_specializes_lower y x) hx⟩
  intro A _ _ _ g hg
  exact h _ _ (upperEmbedding.continuous.comp hg)

end TopologyByExample.UpperChain
