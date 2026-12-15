/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.GDelta.Basic
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Core-compact Lindelöf spaces and regular σ-relatively compact spaces

A Lindelöf core-compact space is σ-relatively compact: every point has an open neighbourhood
way below the whole space, and such a neighbourhood is covered by finitely many members of every
open cover. In a regular space the closure of a set covered by finitely many members of every
open cover is compact, so a regular σ-relatively compact space is σ-compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.SatE

variable {X : Type*} [TopologicalSpace X]

/-- A Lindelöf core-compact space is σ-relatively compact. -/
theorem coreCompact_lindelof_sigmaRelative [CoreCompactSpace X] [LindelofSpace X] :
    CoverGames.SigmaRelative X := by
  have hc : ∀ x : X, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ WayBelowOpen V univ :=
    fun x ↦ CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ x (mem_univ x)
  choose V hVo hxV hVw using hc
  obtain ⟨r, hr, hcov⟩ := (isLindelof_univ (X := X)).elim_countable_subcover V hVo
    fun x _ ↦ mem_iUnion.mpr ⟨x, hxV x⟩
  by_cases hne : r.Nonempty
  · obtain ⟨f, hf⟩ := hr.exists_eq_range hne
    refine ⟨fun n ↦ V (f n), eq_univ_of_forall fun x ↦ ?_, fun n U hU ↦ ?_⟩
    · obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
      obtain ⟨n, rfl⟩ : y ∈ range f := hf ▸ hy
      exact mem_iUnion.mpr ⟨n, hxy⟩
    · have hsub : univ ⊆ ⋃₀ U := fun x _ ↦ by
        obtain ⟨u, hu, hx⟩ := hU.2.2.2 {x} ⟨x, rfl⟩
        exact ⟨u, hu, hx rfl⟩
      obtain ⟨F, hF, hFfin, hVF⟩ := (hVw (f n)).2 U hU.2.1 hsub
      exact ⟨F, hF, hFfin, hVF⟩
  · rw [not_nonempty_iff_eq_empty] at hne
    subst hne
    refine ⟨fun _ ↦ ∅, ?_, fun n U _ ↦ ⟨∅, empty_subset _, finite_empty, by simp⟩⟩
    simp only [iUnion_empty]
    ext x
    simpa using (mem_iUnion₂.mp (hcov (mem_univ x))).elim fun y hy ↦ by simp at hy

/-- In a regular space, the closure of a set covered by finitely many members of every open cover is
compact. -/
theorem isCompact_closure_of_bounded [RegularSpace X] {A : Set X}
    (hA : ∀ U : Set (Set X), CoverGames.Legal .point U → ∃ V ⊆ U, V.Finite ∧ A ⊆ ⋃₀ V) :
    IsCompact (closure A) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} W hWo hcov ↦ ?_
  by_cases hne : (closure A).Nonempty
  · have hc : ∀ x : closure A, ∃ (i : ι) (O : Set X), IsOpen O ∧ (x : X) ∈ O ∧ closure O ⊆ W i := by
      intro x
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov x.property)
      obtain ⟨s, ⟨hs, hsc⟩, hsW⟩ := (closed_nhds_basis (x : X)).mem_iff.mp ((hWo i).mem_nhds hi)
      refine ⟨i, interior s, isOpen_interior, mem_interior_iff_mem_nhds.mpr hs, ?_⟩
      exact (closure_minimal interior_subset hsc).trans hsW
    choose i O hOo hxO hOW using hc
    let g : Option (closure A) → Set X := fun o ↦ o.elim (closure A)ᶜ fun x ↦ O x
    have hL : CoverGames.Legal .point (range g) := by
      refine ⟨⟨_, ⟨none, rfl⟩⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
      · rintro _ ⟨o, rfl⟩
        cases o with
        | none => exact isClosed_closure.isOpen_compl
        | some x => exact hOo x
      · rintro _ ⟨y, rfl⟩
        by_cases hy : y ∈ closure A
        · exact ⟨_, ⟨some ⟨y, hy⟩, rfl⟩, singleton_subset_iff.mpr (hxO ⟨y, hy⟩)⟩
        · exact ⟨_, ⟨none, rfl⟩, singleton_subset_iff.mpr hy⟩
    obtain ⟨V, hV, hVfin, hAV⟩ := hA _ hL
    obtain ⟨t, -, htfin, hAt⟩ := (Set.exists_subset_image_finite_and (f := g) (s := univ)
      (p := fun V : Set (Set X) ↦ A ⊆ ⋃₀ V)).mp ⟨V, by simpa using hV, hVfin, hAV⟩
    have hTfin : {x : closure A | some x ∈ t}.Finite :=
      htfin.preimage (Option.some_injective _).injOn
    have hAT : A ⊆ ⋃ x ∈ {x : closure A | some x ∈ t}, O x := by
      intro a ha
      obtain ⟨_, ⟨o, ho, rfl⟩, hao⟩ := hAt ha
      cases o with
      | none => exact absurd (subset_closure ha) hao
      | some x => exact mem_iUnion₂.mpr ⟨x, ho, hao⟩
    refine ⟨hTfin.toFinset.image i, ?_⟩
    calc closure A ⊆ closure (⋃ x ∈ {x : closure A | some x ∈ t}, O x) := closure_mono hAT
      _ = ⋃ x ∈ {x : closure A | some x ∈ t}, closure (O x) := hTfin.closure_biUnion _
      _ ⊆ _ := by
        refine iUnion₂_subset fun x hx ↦ (hOW x).trans ?_
        exact subset_iUnion₂_of_subset (i x) (Finset.mem_image_of_mem _ (hTfin.mem_toFinset.mpr hx))
          subset_rfl
  · rw [not_nonempty_iff_eq_empty] at hne
    exact ⟨∅, by simp [hne]⟩

/-- A regular σ-relatively compact space is σ-compact. -/
theorem regular_sigmaRelative_sigmaCompact [RegularSpace X] [h : CoverGames.SigmaRelative X] :
    SigmaCompactSpace X := by
  obtain ⟨s, hs, hp⟩ := h.out
  refine ⟨⟨fun n ↦ closure (s n), fun n ↦ isCompact_closure_of_bounded (hp n), ?_⟩⟩
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hs.symm ▸ mem_univ x : x ∈ ⋃ i, s i)
  exact mem_iUnion.mpr ⟨n, subset_closure hn⟩

end TopologyByExample.SatE
