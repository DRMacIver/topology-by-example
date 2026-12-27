/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import Mathlib.Topology.Sequences

/-!
# Testing open sets on compact subspaces

The tests recover order and convergence information, and descend to
closed embeddings without any separation assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The relative trace of `U` is open on each compact set. -/
def Tested (U : Set X) : Prop :=
  ∀ K : Set X, IsCompact K → IsOpen ((↑) ⁻¹' U : Set K)

namespace Tested

variable {U : Set X}

theorem agrees (h : Tested U) {K : Set X} (hk : IsCompact K) :
    ∃ V : Set X, IsOpen V ∧ ∀ x ∈ K, x ∈ V ↔ x ∈ U := by
  obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp (h K hk)
  exact ⟨V, hv, fun x hx ↦ Set.ext_iff.mp he ⟨x, hx⟩⟩

theorem below (h : Tested U) {x y : X} (hs : x ⤳ y) (hy : y ∈ U) : x ∈ U := by
  obtain ⟨V, hv, he⟩ := h.agrees (isCompact_singleton (x := y) |>.insert x)
  exact (he x (by simp)).mp (hs.mem_open hv ((he y (by simp)).mpr hy))

theorem sequence (h : Tested U) {u : ℕ → X} {x : X} (hu : Tendsto u atTop (𝓝 x))
    (hx : x ∈ U) : ∀ᶠ i in atTop, u i ∈ U := by
  obtain ⟨V, hv, he⟩ := h.agrees hu.isCompact_insert_range
  exact (hu.eventually (hv.eventually_mem ((he x (mem_insert _ _)).mpr hx))).mono
    fun i hi ↦ (he _ (Or.inr (mem_range_self i))).mp hi

theorem pullback (h : Tested U) [CompactlyCoherentSpace Y] {f : Y → X} (hf : Continuous f) :
    IsOpen (f ⁻¹' U) :=
  CompactlyCoherentSpace.isOpen_iff.mpr fun _ hk ↦ (h _ (hk.image hf)).preimage
    (hf.restrict (mapsTo_image _ _))

end Tested

/-- Compact coherence passes to closed subspaces. -/
theorem coherent_closed [CompactlyCoherentSpace X] {f : Y → X} (hf : IsClosedEmbedding f) :
    CompactlyCoherentSpace Y := by
  apply CompactlyCoherentSpace.of_isClosed
  intro U h
  apply (hf.isClosed_iff_image_isClosed).mpr
  refine (CompactlyCoherentSpace.isClosed_iff _).mpr fun K hk ↦ ?_
  obtain ⟨V, hv, he⟩ := isClosed_induced_iff.mp (h _ (hf.isCompact_preimage hk))
  refine isClosed_induced_iff.mpr ⟨f '' V, hf.isClosedMap _ hv, ?_⟩
  ext x
  change x.val ∈ f '' V ↔ x.val ∈ f '' U
  constructor
  · rintro ⟨y, hy, heq⟩
    exact ⟨y, (Set.ext_iff.mp he ⟨y, show f y ∈ K by rw [heq]; exact x.property⟩).mp hy, heq⟩
  · rintro ⟨y, hy, heq⟩
    exact ⟨y, (Set.ext_iff.mp he ⟨y, show f y ∈ K by rw [heq]; exact x.property⟩).mpr hy, heq⟩

end TopologyByExample.CoreCube
