/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionMooreCoordinates
public import TopologyByExample.Spaces.DeletionMoore

/-!
# Character and compactness of Moore's L-space

A first-countable subspace must be countable. Otherwise a point all
of whose neighbourhoods are uncountable would admit a countable local
base, each of whose members projects densely to one common coordinate.
This contradicts continuity of that coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion.Moore

open OpenProblemFrontierSpaces OpenProblems.Solutions.MooreLSpace

/-- At a point of countable character in a subspace, some relative
neighbourhood is countable. -/
theorem countable_neighbourhood {A : Set MooreZfcLSpace} (x : A)
    [(𝓝 x).IsCountablyGenerated] : ∃ U ∈ 𝓝 x, (Subtype.val '' U).Countable := by
  by_contra! h
  obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
  let E := ⋃ n, {α | ¬Dense (coordinate α '' (Subtype.val '' U n))}
  have he : E.Countable := countable_iUnion fun n ↦ countable_bad (h _ (hu.mem n))
  obtain ⟨α, -, ha⟩ := not_subset.mp
    (fun hs : (univ : Set OmegaOne) ⊆ E ↦
      not_bddAbove_univ (OmegaOne.bddAbove_of_countable (he.mono hs)))
  let f := coordinate α
  obtain ⟨K, hk, hc, hs⟩ := exists_mem_nhds_isClosed_subset
    (isOpen_compl_singleton.mem_nhds (show f x.val ∈ ({-mooreZ α} : Set UnitAddCircle)ᶜ
      from coordinate_misses α x.val))
  have hf := (continuous_coordinate α).comp (continuous_subtypeVal (p := (· ∈ A)))
  obtain ⟨n, hn⟩ := hu.mem_iff.mp (hf.continuousAt.preimage_mem_nhds hk)
  have hd : Dense (f '' (Subtype.val '' U n)) :=
    by_contra fun e ↦ ha (mem_iUnion.mpr ⟨n, e⟩)
  have hsub : f '' (Subtype.val '' U n) ⊆ K :=
    image_subset_iff.mpr (image_subset_iff.mpr hn)
  exact hs (closure_minimal hsub hc (hd (-mooreZ α))) rfl

/-- Every first-countable subspace is countable. -/
theorem countable_of_firstCountable (A : Set MooreZfcLSpace) [FirstCountableTopology A] :
    A.Countable := by
  have := mooreZfcLSpace_hereditarilyLindelof
  obtain ⟨E, he, ht⟩ := countable_exceptions A
  apply he.mono
  intro x hx
  by_contra h
  obtain ⟨U, hu, hc⟩ := countable_neighbourhood (⟨x, hx⟩ : A)
  obtain ⟨W, hs, hw, hwx⟩ := mem_nhds_iff.mp hu
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hw
  apply ht x ⟨hx, h⟩ V hv hwx
  apply hc.mono
  exact fun y hy ↦ ⟨⟨y, hy.1⟩, hs hy.2, rfl⟩

/-- Moore's L-space is not first countable. -/
theorem not_firstCountable : ¬FirstCountableTopology MooreZfcLSpace := by
  intro _
  have := uncountable
  exact not_countable (countable_univ_iff.mp (countable_of_firstCountable univ))

/-- The space cannot be covered by countably many compact sets. -/
theorem not_sigmaCompact : ¬SigmaCompactSpace MooreZfcLSpace := by
  rintro ⟨K, hk, he⟩
  have := uncountable
  have hc := countable_iUnion fun n ↦ countable_of_compact (hk n)
  rw [he] at hc
  exact not_countable (countable_univ_iff.mp hc)

/-- A compact neighbourhood at every point would force a countable space. -/
theorem not_weaklyLocallyCompact : ¬WeaklyLocallyCompactSpace MooreZfcLSpace := by
  intro _
  have := mooreZfcLSpace_hereditarilyLindelof
  have := uncountable
  obtain ⟨E, he, ht⟩ := countable_exceptions (univ : Set MooreZfcLSpace)
  apply not_countable (countable_univ_iff.mp (he.mono ?_))
  intro x hx
  by_contra h
  obtain ⟨K, hk, hxk⟩ := exists_compact_mem_nhds x
  obtain ⟨V, hs, hv, hxv⟩ := mem_nhds_iff.mp hxk
  exact ht _ ⟨hx, h⟩ _ hv hxv ((countable_of_compact hk).mono (inter_subset_right.trans hs))

/-- Local compactness would imply weak local compactness. -/
theorem not_locallyCompact : ¬LocallyCompactSpace MooreZfcLSpace :=
  fun _ ↦ not_weaklyLocallyCompact inferInstance

/-- An open neighbourhood with compact closure would give a compact neighbourhood. -/
theorem not_locallyRelativelyCompact : ¬LocallyRelativelyCompactSpace MooreZfcLSpace := by
  intro h
  apply not_weaklyLocallyCompact
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, hu, hx, hc⟩ := h.exists_isOpen_isCompact_closure x
  exact ⟨closure U, hc, mem_of_superset (hu.mem_nhds hx) _root_.subset_closure⟩

/-- Local compactness with a countable compact cover also fails. -/
theorem not_sigmaLocallyCompact :
    ¬(SigmaCompactSpace MooreZfcLSpace ∧ WeaklyLocallyCompactSpace MooreZfcLSpace) :=
  fun h ↦ not_sigmaCompact h.1

end TopologyByExample.CountableDeletion.Moore
