/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterRudinDowker
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Dense subsets and the closed part of an ultrafilter extension

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CantorUltrafilter

open UltrafilterClosedExtension

section

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- In a countable dense homogeneous space the complement of any
countable open dense set is discrete. -/
theorem discrete_complement [h : CountableDenseHomogeneousSpace X] {i : Y → X}
    (hi : IsClosedEmbedding i) (hc : (range i)ᶜ.Countable) (hd : Dense (range i)ᶜ) :
    DiscreteTopology Y := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro y
  obtain ⟨e, he⟩ := h.out _ _ hc hd (hc.insert (i y)) (hd.mono (subset_insert _ _))
  have ho := (e.isOpenMap _ hi.isClosed_range.isOpen_compl).preimage hi.continuous
  have hs : i ⁻¹' insert (i y) (range i)ᶜ = {y} := by
    ext z
    exact ⟨fun hz ↦ hi.injective (hz.resolve_right (not_not.mpr (mem_range_self z))),
      fun hz ↦ Or.inl (congrArg i hz)⟩
  rwa [he, hs] at ho

end

variable {R : Type*} [TopologicalSpace R] {u : Ultrafilter ℕ}

/-- Density depends only on the natural-number part. -/
theorem dense_iff (A : Set (UltrafilterClosedExtension R u)) : Dense A ↔ inr ⁻¹' A ∈ u := by
  constructor
  · intro h
    by_contra hn
    have hu := Ultrafilter.compl_mem_iff_notMem.mpr hn
    obtain ⟨n, hm⟩ := Ultrafilter.nonempty_of_mem hu
    obtain ⟨_, ⟨k, hk, rfl⟩, ha⟩ := h.inter_open_nonempty _
      (isOpen_image_inr hu) ⟨_, mem_image_of_mem _ hm⟩
    exact hk ha
  intro h
  refine dense_iff_inter_open.mpr fun U ho hu ↦ ?_
  obtain ⟨n, hn, hn'⟩ := Ultrafilter.nonempty_of_mem
    (inter_mem (preimage_inr_mem_of_isOpen ho hu) h)
  exact ⟨inr n, hn, hn'⟩

theorem dense_core : Dense (range (inr (R := R) (F := u))) :=
  (dense_iff _).mpr (by rw [preimage_range]; exact univ_mem)

/-- A necessary condition for countable dense homogeneity. -/
theorem discrete_of_cdh [CountableDenseHomogeneousSpace (UltrafilterClosedExtension R u)] :
    DiscreteTopology R := by
  apply discrete_complement (isClosedEmbedding_inl (R := R) (F := u))
  · rw [UltrafilterClosedExtension.compl_range_inl]
    exact countable_range _
  rw [UltrafilterClosedExtension.compl_range_inl]
  exact dense_core

theorem large_of_cdh (hu : (u : Filter ℕ) ≤ cofinite)
    [h : CountableDenseHomogeneousSpace (UltrafilterClosedExtension R u)] : Uncountable R := by
  refine ⟨fun hc ↦ ?_⟩
  let X := UltrafilterClosedExtension R u
  have hall : (univ : Set X).Countable := by
    refine ((countable_range (inl (R := R) (F := u))).union (countable_range inr)).mono ?_
    rintro (x | n) -
    · exact .inl (mem_range_self x)
    exact .inr (mem_range_self n)
  have hd : Dense ({inr 0}ᶜ : Set X) := by
    apply (dense_iff _).mpr
    apply hu
    rw [mem_cofinite, preimage_compl, compl_compl]
    exact (finite_singleton _).preimage inr_injective.injOn
  obtain ⟨e, he⟩ := h.out _ _ hall dense_univ (hall.mono (subset_univ _)) hd
  obtain ⟨x, hx⟩ := e.surjective (inr 0)
  exact (show inr 0 ∈ ({inr 0}ᶜ : Set X) from he ▸ ⟨x, mem_univ _, hx⟩) rfl

end TopologyByExample.CantorUltrafilter
