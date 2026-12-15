/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Submetrizable

/-!
# Countably paracompact submetrizable spaces are regular

Let `x` lie in an open set `U`, and let `d` be a metric inducing a coarser topology. The open
set `U` and the complements of the closed `d`-balls of radius `1 / (n + 1)` about `x` form a
countable open cover. Take a locally finite open refinement. The closures of its members that are
not contained in `U` miss `x`, and their union is closed by local finiteness; the union of these
members is an open set containing the complement of `U`, so its complement is a closed
neighbourhood of `x` inside `U`.

The results are in the namespace `TopologyByExample.SubmetrizableCountablyParacompactRegular`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.SubmetrizableCountablyParacompactRegular

/-- In a metrizable space every point has a countable family of open sets, each with a
neighbourhood of the point disjoint from it, covering the complement of the point. -/
theorem exists_open_cover_compl_singleton {X : Type*} (t : TopologicalSpace X)
    (ht : @MetrizableSpace X t) (x : X) : ∃ O : ℕ → Set X, (∀ n, IsOpen[t] (O n)) ∧
      (∀ n, ∃ V, IsOpen[t] V ∧ x ∈ V ∧ Disjoint V (O n)) ∧ ⋃ n, O n = {x}ᶜ := by
  let := metrizableSpaceMetric X
  refine ⟨fun n ↦ (closedBall x (1 / ((n : ℝ) + 1)))ᶜ, fun n ↦ isClosed_closedBall.isOpen_compl,
    fun n ↦ ⟨ball x (1 / ((n : ℝ) + 1)), isOpen_ball, mem_ball_self (by positivity),
      disjoint_compl_right.mono_left ball_subset_closedBall⟩, ?_⟩
  ext y
  simp only [mem_iUnion, mem_compl_iff, mem_closedBall, not_le, mem_singleton_iff]
  constructor
  · rintro ⟨n, hn⟩ rfl
    simp at hn
    linarith [show (0 : ℝ) < 1 / ((n : ℝ) + 1) by positivity]
  · intro hy
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.2 hy)
    exact ⟨n, hn⟩

/-- In a submetrizable space every point has a countable family of open sets, each with a
neighbourhood of the point disjoint from it, covering the complement of the point. -/
theorem exists_open_cover_compl_singleton_of_submetrizable {X : Type*} [τ : TopologicalSpace X]
    [SubmetrizableSpace X] (x : X) : ∃ O : ℕ → Set X, (∀ n, IsOpen[τ] (O n)) ∧
      (∀ n, ∃ V, IsOpen[τ] V ∧ x ∈ V ∧ Disjoint V (O n)) ∧ ⋃ n, O n = {x}ᶜ := by
  obtain ⟨t, hle, ht⟩ := SubmetrizableSpace.exists_metrizable_le (X := X)
  obtain ⟨O, hOo, hOV, hOU⟩ := exists_open_cover_compl_singleton t ht x
  refine ⟨O, fun n ↦ hle _ (hOo n), fun n ↦ ?_, hOU⟩
  obtain ⟨V, hVo, hxV, hVd⟩ := hOV n
  exact ⟨V, hle _ hVo, hxV, hVd⟩

/-- A countably paracompact submetrizable space is regular. -/
theorem regularSpace_of_countablyParacompact_of_submetrizable {X : Type*}
    [τ : TopologicalSpace X] [CountablyParacompactSpace X] [SubmetrizableSpace X] :
    RegularSpace X := by
  classical
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs ↦ ?_
  obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.1 hs
  obtain ⟨O, hOo', hOV, hOU⟩ := exists_open_cover_compl_singleton_of_submetrizable x
  have hOV' : ∀ n, x ∉ closure (O n) := by
    intro n hx
    obtain ⟨V, hVo, hxV, hVd⟩ := hOV n
    obtain ⟨y, hyV, hyO⟩ := mem_closure_iff.1 hx V hVo hxV
    exact hVd.ne_of_mem hyV hyO rfl
  let C : Set (Set X) := insert U (range O)
  have hCc : C.Countable := (countable_range O).insert U
  have hCo : ∀ c ∈ C, IsOpen c := by
    rintro c (rfl | ⟨n, rfl⟩)
    exacts [hUo, hOo' n]
  have hCu : ⋃₀ C = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases hy : y = x
    · exact ⟨U, mem_insert _ _, hy ▸ hxU⟩
    · have : y ∈ ⋃ n, O n := by rw [hOU]; exact hy
      obtain ⟨n, hn⟩ := mem_iUnion.1 this
      exact ⟨O n, mem_insert_of_mem _ ⟨n, rfl⟩, hn⟩
  obtain ⟨V, hVo, hVu, hVlf, hVr⟩ :=
    CountablyParacompactSpace.locallyFinite_refinement C hCc hCo hCu
  let g : V → Set X := fun v ↦ if (v : Set X) ⊆ U then ∅ else closure v
  let w : V → Set X := fun v ↦ if (v : Set X) ⊆ U then ∅ else v
  have hglf : LocallyFinite g := hVlf.closure.subset fun v ↦ by
    simp only [g]; split_ifs <;> simp
  have hgc : IsClosed (⋃ v, g v) := hglf.isClosed_iUnion fun v ↦ by
    simp only [g]; split_ifs
    exacts [isClosed_empty, isClosed_closure]
  have hxg : x ∉ ⋃ v, g v := by
    simp only [mem_iUnion, not_exists]
    intro v hv
    simp only [g] at hv
    split_ifs at hv with hvU
    · exact hv
    · obtain ⟨c, hc, hvc⟩ := hVr v v.property
      rcases hc with rfl | ⟨n, rfl⟩
      · exact hvU hvc
      · exact hOV' n (closure_mono hvc hv)
  have hwo : IsOpen (⋃ v, w v) := isOpen_iUnion fun v ↦ by
    simp only [w]; split_ifs
    exacts [isOpen_empty, hVo v v.property]
  have hwg : (⋃ v, w v) ⊆ ⋃ v, g v := iUnion_mono fun v ↦ by
    simp only [w, g]; split_ifs
    exacts [subset_rfl, subset_closure]
  have hUw : Uᶜ ⊆ ⋃ v, w v := by
    intro y hy
    have : y ∈ ⋃₀ V := hVu ▸ mem_univ y
    obtain ⟨v, hv, hyv⟩ := this
    refine mem_iUnion.2 ⟨⟨v, hv⟩, ?_⟩
    simp only [w]
    split_ifs with h
    · exact hy (h hyv)
    · exact hyv
  refine ⟨(⋃ v, w v)ᶜ, ?_, hwo.isClosed_compl, ?_⟩
  · exact Filter.mem_of_superset (hgc.isOpen_compl.mem_nhds hxg) (compl_subset_compl.2 hwg)
  · exact (compl_subset_comm.1 hUw).trans hUs

end TopologyByExample.SubmetrizableCountablyParacompactRegular
