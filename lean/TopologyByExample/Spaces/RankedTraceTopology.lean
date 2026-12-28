/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceDeletion

/-!
# Extending a finer Cantor topology to the line

Ordinary opens with a permitted finite deletion form the
base. A basic neighbourhood retains its centre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type}

/-- The real line refined by the analytic copies of the given trace. -/
@[ext]
structure Space (r : X ≃ Branch) where
  /-- The original real coordinate. -/
  val : ℝ

variable {r : X ≃ Branch}

/-- Forget the refinement. -/
def out : Space r ≃ ℝ := ⟨Space.val, Space.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩

variable [TopologicalSpace X]

instance : TopologicalSpace (Space r) where
  IsOpen W := ∀ x ∈ W, ∃ U : Set ℝ, IsOpen U ∧ out x ∈ U ∧
    ∃ E, Deleted r E ∧ out x ∉ E ∧ out ⁻¹' (U \ E) ⊆ W
  isOpen_univ := fun x _ ↦
    ⟨univ, isOpen_univ, mem_univ _, ∅, .empty, notMem_empty _, subset_univ _⟩
  isOpen_inter A B ha hb := by
    rintro x ⟨h, k⟩
    obtain ⟨U, hu, hx, E, he, hx', hs⟩ := ha x h
    obtain ⟨V, hv, hy, F, hf, hy', ht⟩ := hb x k
    exact ⟨U ∩ V, hu.inter hv, ⟨hx, hy⟩, E ∪ F, he.union hf, not_or.mpr ⟨hx', hy'⟩,
      fun _ h ↦ ⟨hs ⟨h.1.1, fun p ↦ h.2 (.inl p)⟩, ht ⟨h.1.2, fun p ↦ h.2 (.inr p)⟩⟩⟩
  isOpen_sUnion A ha := by
    rintro x ⟨W, hw, hx⟩
    obtain ⟨U, hu, h, E, he, hx', hs⟩ := ha W hw x hx
    exact ⟨U, hu, h, E, he, hx', hs.trans (subset_sUnion_of_mem hw)⟩

theorem open_iff {W : Set (Space r)} : IsOpen W ↔
    ∀ x ∈ W, ∃ U : Set ℝ, IsOpen U ∧ out x ∈ U ∧
      ∃ E, Deleted r E ∧ out x ∉ E ∧ out ⁻¹' (U \ E) ⊆ W := Iff.rfl

theorem basic {U E : Set ℝ} (hu : IsOpen U) (he : Deleted r E) :
    IsOpen (out (r := r) ⁻¹' (U \ E)) :=
  open_iff.mpr fun _ h ↦ ⟨U, hu, h.1, E, he, h.2, Subset.rfl⟩

theorem continuous_out : Continuous (out : Space r → ℝ) :=
  ⟨fun U h ↦ by simpa using basic h (Deleted.empty (r := r))⟩

theorem Deleted.closed {E : Set ℝ} (he : Deleted r E) :
    IsClosed (out (r := r) ⁻¹' E) := by
  rw [← isOpen_compl_iff, ← preimage_compl]
  simpa only [← compl_eq_univ_sdiff] using basic isOpen_univ he

end TopologyByExample.RankedTrace
