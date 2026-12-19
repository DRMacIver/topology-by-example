/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCompactNetwork
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.CoverGames

/-!
# Relatively compact sets in paracompact spaces

If every open cover of the ambient space has a finite subfamily covering a set,
then only finitely many members of any locally finite family meet it. For an open
family the same members meet its closure. Paracompactness therefore makes the
closure compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The open cover condition on a relatively compact set says it is way below the
whole space, even when the set itself is not open. -/
theorem wayBelowOpen_univ_of_relative {A : Set X}
    (h : ∀ U : Set (Set X), CoverGames.Legal .point U → ∃ V ⊆ U, V.Finite ∧ A ⊆ ⋃₀ V) :
    WayBelowOpen A univ := by
  refine ⟨subset_univ _, fun U ho hc ↦ ?_⟩
  rcases U.eq_empty_or_nonempty with rfl | hne
  · exact ⟨∅, subset_rfl, finite_empty, (subset_univ _).trans hc⟩
  refine h U ⟨hne, ho, fun h ↦ (h rfl).elim, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hc (mem_univ x))
  exact ⟨u, hu, singleton_subset_iff.mpr hx⟩

variable [ParacompactSpace X]

/-- In a paracompact space the closure of a set way below the whole space is compact. -/
theorem WayBelowOpen.isCompact_closure_of_paracompact {A : Set X} (h : WayBelowOpen A univ) :
    IsCompact (closure A) := by
  classical
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  obtain ⟨V, hv, hcov, hlf, hsub⟩ := precise_refinement_set isClosed_closure U ho hc
  have hfin := h.finite_meeting hlf
  refine ⟨hfin.toFinset, fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  exact mem_iUnion₂.mpr ⟨i, hfin.mem_toFinset.mpr (mem_closure_iff.mp hx _ (hv i) hi),
    hsub i hi⟩

/-- Every paracompact σ-relatively compact space is σ-compact. -/
theorem sigmaCompact_of_paracompact_sigmaRelative [h : CoverGames.SigmaRelative X] :
    SigmaCompactSpace X := by
  obtain ⟨s, hs, hp⟩ := h.out
  refine ⟨⟨fun n ↦ closure (s n), fun n ↦
    (wayBelowOpen_univ_of_relative (hp n)).isCompact_closure_of_paracompact, ?_⟩⟩
  exact eq_univ_of_forall fun x ↦ (iUnion_mono fun _ ↦ subset_closure) (hs.ge (mem_univ x))

/-- Compact sets in a paracompact space have compact closures. -/
theorem isCompact_closure_of_paracompact {K : Set X} (hk : IsCompact K) :
    IsCompact (closure K) := by
  apply WayBelowOpen.isCompact_closure_of_paracompact
  refine ⟨subset_univ _, fun U ho hc ↦ ?_⟩
  have hcov : K ⊆ ⋃ u ∈ U, u := by
    rw [← sUnion_eq_biUnion]
    exact (subset_univ _).trans hc
  obtain ⟨F, hf, hfin, hsub⟩ := hk.elim_finite_subcover_image (c := id) ho hcov
  exact ⟨F, hf, hfin, by simpa only [id_eq, sUnion_eq_biUnion] using hsub⟩

/-- A paracompact space with compact neighbourhoods has closed compact neighbourhoods. -/
theorem locallyRelativelyCompact_of_paracompact_weaklyLocallyCompact
    [WeaklyLocallyCompactSpace X] : LocallyRelativelyCompactSpace X := by
  refine locallyRelativelyCompactSpace_iff_closed.mpr fun x ↦ ?_
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  exact ⟨closure K, Filter.mem_of_superset hx subset_closure, isClosed_closure,
    isCompact_closure_of_paracompact hk⟩

/-- A paracompact σ-compact space of second category has a compact neighbourhood. -/
theorem not_nowhere_of_paracompact_sigmaCompact [SigmaCompactSpace X]
    (h : ¬ IsMeagre (univ : Set X)) : ¬ NowhereLocallyCompactSpace X := by
  intro hn
  apply h
  rw [← iUnion_compactCovering]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  exact hn.out _ (isCompact_closure_of_paracompact (isCompact_compactCovering X n))

end TopologyByExample
