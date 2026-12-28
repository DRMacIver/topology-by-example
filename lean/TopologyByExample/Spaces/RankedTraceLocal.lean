/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceTopology

/-!
# Countable choices for each motion

If the trace is first countable, every copy needs only a countable local base at the given
point for all deletions from that copy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem patches [FirstCountableTopology X] (p : ℝ) (g : Motion) :
    ∃ T : ℕ → Set ℝ, (∀ n, Deleted r (T n) ∧ p ∉ T n) ∧
      ∀ F : Set X, IsClosed F → p ∉ place r g '' F → ∃ n, place r g '' F ⊆ T n := by
  by_cases h : p ∈ range (place r g)
  · obtain ⟨x, rfl⟩ := h
    obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
    refine ⟨fun n ↦ place r g '' (interior (U n))ᶜ, fun n ↦
      ⟨.image g _ isOpen_interior.isClosed_compl, ?_⟩, fun F hf hn ↦ ?_⟩
    · rintro ⟨y, hy, he⟩
      obtain rfl := place_injective r g he
      exact hy (mem_interior_iff_mem_nhds.mpr (hu.mem n))
    have hnx : x ∈ Fᶜ := by
      exact fun h ↦ hn (mem_image_of_mem _ h)
    obtain ⟨n, hs⟩ := hu.mem_iff.mp (hf.isOpen_compl.mem_nhds hnx)
    exact ⟨n, image_mono fun _ h h' ↦ hs (interior_subset h') h⟩
  refine ⟨fun _ ↦ place r g '' univ, fun _ ↦ ⟨.image _ _ isClosed_univ, ?_⟩,
    fun _ _ _ ↦ ⟨0, image_mono (subset_univ _)⟩⟩
  rwa [image_univ]

theorem bounded_patches [FirstCountableTopology X] (p : ℝ) :
    ∃ T : List (Motion × ℕ) → Set ℝ, (∀ L, Deleted r (T L) ∧ p ∉ T L) ∧
      ∀ E, Deleted r E → p ∉ E → ∃ L, E ⊆ T L := by
  classical
  choose U hU hs using patches (r := r) p
  let T (L : List (Motion × ℕ)) := ⋃ i ∈ L, U i.1 i.2
  have add (a) (L) : T (a :: L) = U a.1 a.2 ∪ T L := by
    simp [T]
  refine ⟨T, ?_, ?_⟩
  · intro L
    induction L with
    | nil => simpa [T] using And.intro (Deleted.empty (r := r)) (notMem_empty p)
    | cons a L ih =>
      rw [add]
      exact ⟨(hU _ _).1.union ih.1, not_or.mpr ⟨(hU _ _).2, ih.2⟩⟩
  intro E he
  induction he with
  | empty => exact fun _ ↦ ⟨[], empty_subset _⟩
  | image g F h =>
    intro hn
    obtain ⟨n, ht⟩ := hs g F h hn
    exact ⟨[(g, n)], by rw [add]; exact ht.trans subset_union_left⟩
  | union _ _ ha hb =>
    intro hn
    obtain ⟨A, hA⟩ := ha (not_or.mp hn).1
    obtain ⟨B, hB⟩ := hb (not_or.mp hn).2
    refine ⟨A ++ B, ?_⟩
    refine union_subset (hA.trans ?_) (hB.trans ?_)
    · rintro z hz
      obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp hz
      exact mem_iUnion₂.mpr ⟨i, List.mem_append.mpr (.inl hi), hm⟩
    rintro z hz
    obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp hz
    exact mem_iUnion₂.mpr ⟨i, List.mem_append.mpr (.inr hi), hm⟩

end TopologyByExample.RankedTrace
