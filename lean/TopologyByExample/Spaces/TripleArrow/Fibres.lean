/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TripleArrow.Basic

/-!
# A totally disconnected space with large quasicomponents

Index copies of the triple arrow by a totally disconnected space C without
isolated points. Retain only those product-open sets in which each point
is accompanied by the middle points at the same height in all sufficiently
nearby copies, with the possible exception of its own copy.

The fibres have their original topology, and the index projection remains
continuous, so the entire space is totally disconnected. The three points
at any fixed height of a fibre now have a common convergent filter.
Consequently any clopen set meeting that fibre contains it in full.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample

/-- A family of triple arrows with additional limits for middle points. -/
structure TripleArrowFibres (C : Type*) where
  /-- The index of the fibre. -/
  base : C
  /-- The point in this fibre. -/
  value : TripleArrow

namespace TripleArrowFibres

open TripleArrow

variable {C : Type*}

/-- The canonical map from the ordinary product. -/
def pack (p : C × TripleArrow) : TripleArrowFibres C := ⟨p.1, p.2⟩

variable [TopologicalSpace C]

instance : TopologicalSpace (TripleArrowFibres C) where
  IsOpen U := IsOpen (pack ⁻¹' U) ∧ ∀ t x, mk t x ∈ U →
    ∀ᶠ s in 𝓝[≠] t, mk s (mid (height x)) ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ hu hv := ⟨hu.1.inter hv.1, fun t x h ↦
    (hu.2 t x h.1).and (hv.2 t x h.2)⟩
  isOpen_sUnion S h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    · rintro t x ⟨U, hu, hx⟩
      exact ((h U hu).2 t x hx).mono fun _ hs ↦ mem_sUnion.mpr ⟨U, hu, hs⟩

/-- The topology is coarser than the product topology. -/
theorem continuous_pack : Continuous (pack (C := C)) := continuous_def.mpr fun _ h ↦ h.1

/-- The index projection remains continuous. -/
theorem continuous_base : Continuous (base (C := C)) :=
  continuous_def.mpr fun _ hu ↦ ⟨hu.preimage continuous_fst,
    fun _ _ ht ↦ mem_nhdsWithin_of_mem_nhds (hu.mem_nhds ht)⟩

/-- The height of a point depends continuously on it. -/
theorem continuous_level : Continuous (fun p : TripleArrowFibres C ↦ height p.value) :=
  continuous_def.mpr fun _ hu ↦ ⟨hu.preimage (continuous_height.comp continuous_snd),
    fun _ _ ht ↦ Eventually.of_forall fun _ ↦ ht⟩

/-- Each copy has the original triple arrow topology. -/
theorem embedding [T1Space C] (t : C) : IsEmbedding (mk t) := by
  have hc : Continuous (mk t) := continuous_pack.comp (continuous_const.prodMk continuous_id)
  refine ⟨⟨TopologicalSpace.ext (funext fun S ↦ propext ?_)⟩,
    fun _ _ he ↦ (mk.inj he).2⟩
  rw [isOpen_induced_iff]
  refine ⟨fun hs ↦ ?_, ?_⟩
  · let U : Set (TripleArrowFibres C) := {p | p.base ≠ t ∨ p.value ∈ S}
    refine ⟨U, ⟨?_, ?_⟩, by ext; simp [U]⟩
    · exact ((isClosed_singleton (x := t)).isOpen_compl.preimage continuous_fst).union
        (hs.preimage continuous_snd)
    · intro s x _
      by_cases h : s = t
      · subst s
        filter_upwards [self_mem_nhdsWithin] with u hu using Or.inl hu
      · filter_upwards [mem_nhdsWithin_of_mem_nhds (isClosed_singleton.isOpen_compl.mem_nhds
          (show s ∈ ({t}ᶜ : Set C) from h))] with u hu using Or.inl hu
  · rintro ⟨U, hu, rfl⟩
    exact hu.preimage hc

instance [T1Space C] [TotallyDisconnectedSpace C] :
    TotallyDisconnectedSpace (TripleArrowFibres C) := by
  refine ⟨fun S _ hs ↦ ?_⟩
  rcases S.eq_empty_or_nonempty with rfl | ⟨⟨t, x⟩, hx⟩
  · exact subsingleton_empty
  have hsub : S ⊆ range (mk t) := by
    rintro ⟨u, y⟩ hy
    have he : u = t := (hs.image base continuous_base.continuousOn).subsingleton
      (mem_image_of_mem base hy) (mem_image_of_mem base hx)
    subst u
    exact mem_range_self y
  have hp : IsPreconnected (mk t ⁻¹' S) := by
    rw [← (embedding t).isInducing.isPreconnected_image, image_preimage_eq_of_subset hsub]
    exact hs
  rw [← image_preimage_eq_of_subset hsub]
  exact hp.subsingleton.image _

/-- When the index space has no isolated points, a clopen set containing
a point of a fibre contains all of that fibre. -/
theorem clopen_fibre [T1Space C] [∀ t : C, (𝓝[≠] t).NeBot]
    {U : Set (TripleArrowFibres C)} (hu : IsClopen U) {t : C} {x : TripleArrow}
    (hx : mk t x ∈ U) (z : TripleArrow) : mk t z ∈ U := by
  have he (y : TripleArrow) : mk t y ∈ U ↔ mk t (mid (height y)) ∈ U := by
    constructor
    · intro h
      by_contra hn
      obtain ⟨s, hs, hs'⟩ := ((hu.2.2 t y h).and (hu.compl.2.2 t _ hn)).exists
      exact hs' hs
    · intro h
      by_contra hn
      obtain ⟨s, hs, hs'⟩ := ((hu.2.2 t _ h).and (hu.compl.2.2 t y hn)).exists
      exact hs' hs
  have h := eq_univ_of_saturated (hu.preimage (embedding t).continuous) ⟨x, hx⟩ he
  exact show z ∈ mk t ⁻¹' U from h.symm.subset (mem_univ z)

end TripleArrowFibres

end TopologyByExample
