/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceIncidence

/-!
# Topology of a split sequence fan

A set is open when its traces on the fibres are open and its
special points have tails within the set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Space

variable {X F : Type} [TopologicalSpace F] {M : Data X F}

instance : TopologicalSpace M.Space where
  IsOpen U := (∀ u, IsOpen (site (M := M) u ⁻¹' U)) ∧
    (∀ x, tip x ∈ U → ∃ k, M.row x k ⊆ U) ∧
    (∀ d, limit d ∈ U → ∃ k, M.ray d k ⊆ U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ,
    fun _ _ ↦ ⟨0, subset_univ _⟩, fun _ _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter _ _ h g := by
    refine ⟨fun u ↦ (h.1 u).inter (g.1 u), fun x hx ↦ ?_, fun d hd ↦ ?_⟩
    · obtain ⟨k, hk⟩ := h.2.1 x hx.1
      obtain ⟨l, hl⟩ := g.2.1 x hx.2
      exact ⟨max k l, subset_inter ((row_mono (le_max_left _ _)).trans hk)
        ((row_mono (le_max_right _ _)).trans hl)⟩
    obtain ⟨k, hk⟩ := h.2.2 d hd.1
    obtain ⟨l, hl⟩ := g.2.2 d hd.2
    exact ⟨max k l, subset_inter ((ray_mono (le_max_left _ _)).trans hk)
      ((ray_mono (le_max_right _ _)).trans hl)⟩
  isOpen_sUnion _ h := by
    refine ⟨fun u ↦ ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun V hv ↦ (h V hv).1 u
    · rintro x ⟨V, hv, hx⟩
      obtain ⟨k, hk⟩ := (h V hv).2.1 x hx
      exact ⟨k, hk.trans (subset_sUnion_of_mem hv)⟩
    rintro d ⟨V, hv, hd⟩
    obtain ⟨k, hk⟩ := (h V hv).2.2 d hd
    exact ⟨k, hk.trans (subset_sUnion_of_mem hv)⟩

theorem isOpen_iff {U : Set M.Space} :
    IsOpen U ↔ (∀ u, IsOpen (site u ⁻¹' U)) ∧
    (∀ x, tip x ∈ U → ∃ k, M.row x k ⊆ U) ∧
    (∀ d, limit d ∈ U → ∃ k, M.ray d k ⊆ U) := Iff.rfl

theorem row_of_open {U : Set M.Space} {x : X} (h : IsOpen U) (hx : tip x ∈ U) :
    ∃ k, M.row x k ⊆ U := (isOpen_iff.mp h).2.1 x hx

theorem ray_of_open {U : Set M.Space} {d : Direction X} (h : IsOpen U) (hd : limit d ∈ U) :
    ∃ k, M.ray d k ⊆ U := (isOpen_iff.mp h).2.2 d hd

end TopologyByExample.SplitSequences.Data
