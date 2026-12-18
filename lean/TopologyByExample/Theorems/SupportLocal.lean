/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Theorems.GridProperties

/-!
# Local properties of finite support extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FiniteSupportExtension

variable {X : Type*} [TopologicalSpace X]

/-- Charts separate vertices and the original space is open. -/
theorem t0_of_t0 [T0Space X] : T0Space (FiniteSupportExtension X) := by
  refine (t0Space_iff_inseparable _).mpr ?_
  rintro (x | A) (y | B) h
  · exact congrArg base (isOpenEmbedding_base.isEmbedding.inseparable_iff.mp h).eq
  · obtain ⟨_, he⟩ := (h.mem_open_iff isOpenEmbedding_base.isOpen_range).mp (mem_range_self _)
    cases he
  · obtain ⟨_, he⟩ := (h.mem_open_iff isOpenEmbedding_base.isOpen_range).mpr (mem_range_self _)
    cases he
  exact congrArg vertex (Finset.Subset.antisymm
    ((h.mem_open_iff (isOpen_chart B)).mpr (vertex_mem_chart.mpr (Finset.Subset.refl _)))
    ((h.mem_open_iff (isOpen_chart A)).mp (vertex_mem_chart.mpr (Finset.Subset.refl _))))

/-- The union of supports of a compact neighbourhood gives a compact neighbourhood. -/
theorem weaklyLocallyCompact_of_extension [WeaklyLocallyCompactSpace (FiniteSupportExtension X)] :
    WeaklyLocallyCompactSpace X := by
  constructor
  intro x
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds (base x)
  refine ⟨_, isCompact_supports hk, mem_of_superset (continuous_base.continuousAt hx) ?_⟩
  intro y hy
  exact mem_iUnion₂.mpr ⟨base y, hy, by simp⟩

/-- Regular open refinements of singleton charts isolate each original point. -/
theorem discrete_of_semiregular [SemiregularSpace (FiniteSupportExtension X)] :
    DiscreteTopology X := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  obtain ⟨V, hv, hx, hs⟩ := SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open
    (vertex_mem_chart.mpr (Finset.Subset.refl {x})) (isOpen_chart {x})
  have ho : IsOpen V := (show IsRegularOpen V from hv).isOpen
  have h0 := (isOpen_iff.mp ho).2 _ hx (vertex ∅) (Finset.empty_subset _)
  have hvo := (isOpen_iff.mp ho).1
  suffices base ⁻¹' V = {x} by rwa [← this]
  refine Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr
    ((isOpen_iff.mp ho).2 _ hx (base x) (Finset.Subset.refl _)))
  have he : vertex {y} ∈ interior (closure V) := by
    refine interior_maximal (s := closure V)
      ?_ (isOpen_support_subset hvo) (show (support (vertex {y}) : Set X) ⊆ base ⁻¹' V by
        simpa using hy)
    rintro (z | F) h
    · exact subset_closure (h (by simp : z ∈ (support (base z) : Set X)))
    exact closure_mono (singleton_subset_iff.mpr h0)
      (specializes_vertex (Finset.empty_subset _)).mem_closure
  rw [show interior (closure V) = V from hv] at he
  exact Finset.mem_singleton.mp (Finset.singleton_subset_iff.mp (vertex_mem_chart.mp (hs he)))

/-- A vertex in a closure either sees a subvertex in the set or a support
point in the closure of its trace. -/
theorem frechetUrysohn_of_frechetUrysohn [FrechetUrysohnSpace X] :
    FrechetUrysohnSpace (FiniteSupportExtension X) := by
  constructor
  intro S x hx
  let T := base ⁻¹' S
  have liftSeq (y : X) (hy : y ∈ closure T) (hs : base y ⤳ x) : x ∈ seqClosure S := by
    obtain ⟨u, hu, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hy
    exact ⟨base ∘ u, hu, ((continuous_base.tendsto _).comp ht).mono_right hs⟩
  cases x with
  | base x =>
    refine liftSeq x (mem_closure_iff.mpr fun U ho hu ↦ ?_) (specializes_refl _)
    obtain ⟨_, ⟨y, hy, rfl⟩, hys⟩ := mem_closure_iff.mp hx _
      (isOpenEmbedding_base.isOpenMap _ ho) (mem_image_of_mem base hu)
    exact ⟨y, hy, hys⟩
  | vertex F =>
    by_cases h : ∃ y ∈ F, y ∈ closure T
    · obtain ⟨y, hy, hc⟩ := h
      exact liftSeq y hc (specializes_vertex (Finset.singleton_subset_iff.mpr hy))
    have hf : (F : Set X) ⊆ (closure T)ᶜ := fun y hy hc ↦ h ⟨y, hy, hc⟩
    obtain ⟨z, ⟨hz, he⟩, hs⟩ := mem_closure_iff.mp hx _
      ((isOpen_chart F).inter (isOpen_support_subset isClosed_closure.isOpen_compl))
      ⟨vertex_mem_chart.mpr (Finset.Subset.refl _), hf⟩
    cases z with
    | base y => exact (he (by simp : y ∈ (support (base y) : Set X)) (subset_closure hs)).elim
    | vertex G =>
      exact ⟨fun _ ↦ vertex G, fun _ ↦ hs,
        tendsto_const_nhds.mono_right (specializes_vertex (vertex_mem_chart.mp hz))⟩

end TopologyByExample.FiniteSupportExtension
