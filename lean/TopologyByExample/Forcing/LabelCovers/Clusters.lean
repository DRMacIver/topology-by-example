/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Ordinals

/-!
# Passing from a filter base to one tuple

A filter base on the k-element subsets of an interval of countable
ordinals gives a cluster tuple in a compact power. Each coordinate
lies in the closure of the corresponding tail of the sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

open Set

variable {X : Type} [TopologicalSpace X] [CompactSpace X]
  {n : ℕ} {a b : OmegaOne} {D : ZFSet.{0}}

/-- A cluster point of the tuples selected from each member of a block. -/
theorem cluster (x : OmegaOne → X) (h : Block ambient (zfNat n) (idx a) (idx b) D) :
    ∃ z : Fin n → X, (∀ j, z j ∈ closure (x '' Ici a)) ∧
      ∀ G : Set (Fin n → X), IsOpen G → z ∈ G → ∀ A ∈ D,
        ∃ s ∈ A, ∃ y ∈ G, ∀ i ∈ s, ∃ d, idx d = i ∧ ∃ j, y j = x d := by
  obtain ⟨⟨A, hA, -⟩, hn, hd, hs⟩ := h
  have : Nonempty D := ⟨⟨A, hA⟩⟩
  obtain ⟨f, hf⟩ := listings n
  let T (A : D) := (fun s ↦ x ∘ f s) '' {s | s ∈ A.val}
  have hne (A : D) : (T A).Nonempty :=
    (show {s | s ∈ A.val}.Nonempty from (hn _ A.property).imp fun _ h ↦ h.1).image _
  have hdir : Directed (· ⊇ ·) (fun A : D ↦ closure (T A)) := by
    intro B C
    obtain ⟨E, he, h₁, h₂⟩ := hd B.val B.property C.val C.property
    exact ⟨⟨E, he⟩, closure_mono (image_mono fun _ hx ↦ h₁ hx),
      closure_mono (image_mono fun _ hx ↦ h₂ hx)⟩
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun A ↦ closure (T A)) hdir (fun A ↦ (hne A).closure)
    (fun _ ↦ isClosed_closure.isCompact) (fun _ ↦ isClosed_closure)
  have inside {s} (hb : s ⊆ idx b) : s ⊆ W :=
    fun _ hx ↦ isOrdinal_aleph1In.subset_of_mem (ords.mem b) (hb hx)
  refine ⟨z, fun j ↦ ?_, fun G ho hg E he ↦ ?_⟩
  · have hcl := mem_iInter.mp hz (⟨A, hA⟩ : D)
    refine closure_mono ?_ (image_closure_subset_closure_image (continuous_apply j)
      (mem_image_of_mem _ hcl))
    rintro _ ⟨_, ⟨s, ht, rfl⟩, rfl⟩
    obtain ⟨h₁, h₂, h₃⟩ := hs A hA s ht
    exact ⟨f s j, le_of_not_gt fun h ↦ h₂ _ ((hf s (inside h₁) h₃).1 j)
      (lt_iff.mpr h), rfl⟩
  · obtain ⟨y, hy, s, ht, rfl⟩ := mem_closure_iff.mp (mem_iInter.mp hz (⟨E, he⟩ : D)) G ho hg
    obtain ⟨h₁, -, h₃⟩ := hs E he s ht
    refine ⟨s, ht, _, hy, fun i hi ↦ ?_⟩
    obtain ⟨d, rfl⟩ := (ords.mem_iff i).mp (inside h₁ hi)
    obtain ⟨j, hj⟩ := (hf s (inside h₁) h₃).2 d hi
    exact ⟨d, rfl, j, congrArg x hj⟩

end TopologyByExample.Forcing.LabelCovers
