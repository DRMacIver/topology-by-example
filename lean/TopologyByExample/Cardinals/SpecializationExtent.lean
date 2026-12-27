/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecializationCover
public import TopologyByExample.Cardinals.CountableExtent
public import TopologyByExample.Cardinals.SparseTwin002
import Mathlib.Tactic.TypeStar

/-!
# Closed discrete sets along specialization covers

A closed discrete set contains no point that specializes to
a different point. Apart from an exceptional point, all its members
therefore lie in the given subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

namespace SpecializationCover

variable {f : X → Y} {D : Set Y}

private theorem preimage_discrete (hf : IsClosedEmbedding f) (hd : IsDiscrete D) :
    IsDiscrete (f ⁻¹' D) := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen] at hd ⊢
  intro x hx
  obtain ⟨U, ho, he⟩ := hd (f x) hx
  refine ⟨_, ho.preimage hf.continuous, ?_⟩
  rw [← preimage_inter, he]
  ext
  simp [hf.injective.eq_iff]

/-- Discarding the exceptional point is the only possible loss of size. -/
theorem mk_le_preimage (h : SpecializationCover f) (hf : IsClosedEmbedding f)
    (hc : IsClosed D) (hd : IsDiscrete D) : #D ≤ max ℵ₀ #(f ⁻¹' D) := by
  obtain ⟨_, F, hF, hp⟩ := h
  have hs : D ⊆ F ∪ f '' (f ⁻¹' D) := by
    intro y hy
    rcases hp y with hm | ⟨x, hx⟩
    · exact .inl hm
    have hfx := closure_minimal (singleton_subset_iff.mpr hy) hc hx.mem_closure
    obtain ⟨W, ho, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd (f x) hfx
    have hw := (singleton_subset_iff.mp he.ge : f x ∈ W ∩ D).1
    have hy' : y ∈ W ∩ D := ⟨hx.mem_open ho hw, hy⟩
    rw [he, mem_singleton_iff] at hy'
    exact .inr ⟨x, hfx, hy'.symm⟩
  refine (mk_le_mk_of_subset hs).trans ((mk_union_le _ _).trans ?_)
  rw [mk_image_eq hf.injective]
  have hh := le_aleph0_iff_set_countable.mpr hF.countable
  exact (add_le_add (hh.trans (le_max_left _ _)) (le_max_right _ _)).trans_eq
    (add_eq_self (le_max_left _ _))

/-- A closed embedding giving a specialization cover preserves extent. -/
theorem extent_eq (h : SpecializationCover f) (hf : IsClosedEmbedding f) :
    extent Y = extent X := by
  refine le_antisymm ((extent_le_iff (aleph0_le_extent X)).mpr fun D hc hd ↦ ?_)
    (extent_le_of_isClosedEmbedding hf)
  exact (h.mk_le_preimage hf hc hd).trans (max_le (aleph0_le_extent _)
    (mk_le_extent (hc.preimage hf.continuous) (preimage_discrete hf hd)))

/-- Countable extent is equivalent on both sides. -/
theorem countableExtent_iff (h : SpecializationCover f) (hf : IsClosedEmbedding f) :
    (∀ s : Set Y, ¬ s.Countable → ∃ y, AccPt y (𝓟 s)) ↔
      ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  rw [← extent_eq_aleph0_iff, ← extent_eq_aleph0_iff, h.extent_eq hf]

/-- Closed discrete witnesses of size at least the continuum pass both ways. -/
theorem closedDiscrete_iff (h : SpecializationCover f) (hf : IsClosedEmbedding f) :
    (∃ D : Set Y, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) ↔
      ∃ S : Set X, IsClosed S ∧ IsDiscrete S ∧ 𝔠 ≤ #S := by
  constructor
  · rintro ⟨D, hc, hd, hn⟩
    refine ⟨_, hc.preimage hf.continuous, preimage_discrete hf hd, ?_⟩
    exact le_of_not_gt fun hlt ↦ (max_lt Cardinal.aleph0_lt_continuum hlt).not_ge
      (hn.trans (h.mk_le_preimage hf hc hd))
  rintro ⟨S, hc, hd, hn⟩
  refine ⟨_, hf.isClosedMap _ hc, hd.image hf.isInducing, ?_⟩
  rwa [mk_image_eq hf.injective]

end SpecializationCover

end TopologyByExample
