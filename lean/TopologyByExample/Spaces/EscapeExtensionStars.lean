/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapeTreeExtension
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.StarCovering
import TopologyByExample.Theorems.SparseTwin013
import Mathlib.Analysis.Real.Cardinality

/-!
# Closed sets and strong star-compactness of the extension

When escaping sequences detect all closed noncompact sets in the original
space, every closed subset disjoint from the added points is compact.
This applies to the complement of the star of the shared point. It also
applies to all countable closed sets, since the closure of every added
point contains uncountably many vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.EscapeExtension

variable {X : Type*} [TopologicalSpace X]

/-- A closed set containing an added point is uncountable. -/
theorem subset_old_of_countable_closed {F : Set (EscapeExtension X)}
    (hc : F.Countable) (hf : IsClosed F) : F ⊆ range old := by
  have miss (E : CompactEscape X) (w : List ℝ) : ∃ r, vertex E (r :: w) ∉ F := by
    by_contra! h
    have hi : Injective (fun r ↦ vertex E (r :: w)) := by
      intro r s he
      exact (List.cons.inj (vertex.inj he).2).1
    exact not_countable_univ ((hc.preimage hi).mono fun r _ ↦ h r)
  rintro (x | _ | ⟨E, w⟩) hx
  · exact mem_range_self _
  · obtain ⟨r, hr⟩ := miss default []
    obtain ⟨n, hn⟩ := hf.isOpen_compl.2 _ _ hr
    exact (hn (show shared ∈ block default [r] n from trivial) hx).elim
  obtain ⟨r, hr⟩ := miss E w
  obtain ⟨n, hn⟩ := hf.isOpen_compl.2 _ _ hr
  exact (hn (show vertex E w ∈ block E (r :: w) n from ⟨rfl, List.suffix_cons _ _⟩) hx).elim

/-- Compact subsets of a Hausdorff ground space remain closed in the extension. -/
theorem isClosed_image_old [T2Space X] {K : Set X} (hk : IsCompact K) :
    IsClosed (old '' K) := by
  rw [← isOpen_compl_iff]
  refine ⟨?_, ?_⟩
  · rw [preimage_compl, preimage_image_eq _ isOpenEmbedding_old.injective]
    exact hk.isClosed.isOpen_compl
  intro E w _
  obtain ⟨n, hn⟩ := eventually_atTop.1 (E.escapes K hk)
  refine ⟨n, ?_⟩
  rintro _ h ⟨x, hx, rfl⟩
  obtain ⟨k, hk, hxk⟩ : ∃ k ≥ n, x ∈ E.part k := h
  exact disjoint_left.mp (hn k hk) hx hxk

/-- A closed subset of the extension confined to the original space is compact
when the latter maps with compact fibres to a first countable compact Hausdorff space. -/
theorem isCompact_of_closed_old [T2Space X] [PrespectralSpace X] {Y : Type*}
    [TopologicalSpace Y] [CompactSpace Y] [FirstCountableTopology Y] [T2Space Y]
    {f : X → Y} (hf : Continuous f) (hi : ∀ y, IsCompact (f ⁻¹' {y}))
    {F : Set (EscapeExtension X)} (hc : IsClosed F) (hs : F ⊆ range old) : IsCompact F := by
  have h : IsCompact (old ⁻¹' F) := by
    by_contra hn
    obtain ⟨E, he⟩ := CompactEscape.exists_meeting hf hi
      (hc.preimage isOpenEmbedding_old.continuous) hn
    have hm : vertex E [] ∉ F := fun hx ↦ by
      obtain ⟨_, h⟩ := hs hx
      cases h
    obtain ⟨n, hsub⟩ := hc.isOpen_compl.2 _ _ hm
    obtain ⟨x, hx, hx'⟩ := he n
    exact hsub (show old x ∈ block E [] n from ⟨n, le_rfl, hx'⟩) hx
  rw [← image_preimage_eq_of_subset hs]
  exact h.image isOpenEmbedding_old.continuous

variable (h : ∀ F : Set (EscapeExtension X), IsClosed F → F ⊆ range old → IsCompact F)

include h

open StarCover in
/-- The star of the shared point leaves a compact remainder. -/
theorem stronglyStarCompact : StarCover.StronglyStarCompact (EscapeExtension X) := by
  intro 𝒰 ho hc
  let S := star {shared} 𝒰
  have hos : IsOpen S := isOpen_sUnion fun _ h ↦ ho _ h.1
  have hs : Sᶜ ⊆ range old := by
    intro z hz
    obtain ⟨U, hu, hm⟩ := covered hc z
    have hn : shared ∉ U :=
      fun hp ↦ hz (mem_star.mpr ⟨U, hu, hm, shared, rfl, hp⟩)
    cases z with
    | old x => exact mem_range_self _
    | shared => exact (hn hm).elim
    | vertex E w =>
      obtain ⟨n, hx⟩ := (ho U hu).2 E w hm
      exact (hn (hx trivial)).elim
  choose U hu hm using covered hc
  obtain ⟨s, hs⟩ := (h _ hos.isClosed_compl hs).elim_finite_subcover U (fun x ↦ ho _ (hu x))
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  refine ⟨insert shared (s : Set (EscapeExtension X)), s.finite_toSet.insert _,
    eq_univ_of_forall fun x ↦ ?_⟩
  by_cases hx : x ∈ S
  · exact star_mono (singleton_subset_iff.mpr (mem_insert _ _)) hx
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs hx)
  exact mem_star.mpr ⟨_, hu i, hxi, i, Or.inr hi, hm i⟩

/-- Closed discrete sets consist of closed points and hence are compact. -/
theorem limitPointCompact :
    ∀ F : Set (EscapeExtension X), F.Infinite → ∃ x, AccPt x (𝓟 F) := by
  intro F hf
  by_contra! hn
  obtain ⟨hc, hd⟩ := isClosed_and_isDiscrete_iff_forall_not_accPt.mpr hn
  refine hf ((h _ hc ?_).finite hd)
  intro x hx
  exact subset_old_of_countable_closed (countable_singleton x)
    (isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr hx) hd hc) rfl

/-- A countable closed set can be separated from a disjoint closed set by an
original compact open set, which remains clopen in the extension. -/
theorem pseudonormal [T2Space X] [PrespectralSpace X] :
    PseudonormalSpace (EscapeExtension X) where
  out F G hc hf hg hd := by
    have hs := subset_old_of_countable_closed hc hf
    have hk : IsCompact (old ⁻¹' F) := by
      rw [isOpenEmbedding_old.toIsEmbedding.isCompact_iff, image_preimage_eq_of_subset hs]
      exact h F hf hs
    obtain ⟨W, hw, ho, hF, hG⟩ := PrespectralSpace.exists_isCompact_and_isOpen_between hk
      (hg.isOpen_compl.preimage isOpenEmbedding_old.continuous)
      (preimage_mono hd.subset_compl_right)
    refine ⟨old '' W, (old '' W)ᶜ, isOpenEmbedding_old.isOpenMap W ho,
      (isClosed_image_old hw).isOpen_compl, ?_, ?_, disjoint_compl_right⟩
    · exact (image_preimage_eq_of_subset hs).symm.subset.trans (image_mono hF)
    exact fun _ hx hm ↦ image_subset_iff.mpr hG hm hx

end TopologyByExample.EscapeExtension
