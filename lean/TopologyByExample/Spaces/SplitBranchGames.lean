/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitBranchCountable
public import TopologyByExample.Spaces.SplitBranchProfile
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# A compact cover with no countable compact subcover

Take the complements of the cut-zero branches. Every compact set misses one
of those branches. A countable selection fails on a compact branch meeting
every branch named by the selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.SplitBranch

open CoverGames

variable {X : Type} [Levels X] [Family X]

/-- Every compact set misses an entire cut-zero branch. -/
theorem misses_branch (h : Complete (branches (X := X))) {K : Set X} (hK : IsCompact K) :
    ∃ B ∈ branches, B.cut = 0 ∧ K ⊆ B.supportᶜ := by
  obtain ⟨B, hB, (⟨hi, hl, hu⟩ | ⟨ht, hd⟩)⟩ := h.alternative K (bounded hK)
  · obtain ⟨x, hx, hx'⟩ := meets_upper hK hB (hi.mono fun _ hy ↦ ⟨hl hy, .inl hy⟩)
    exact (hu hx' hx).elim
  exact ⟨B, hB, ht, fun _ hx h ↦ hd h hx⟩

/-- The complements of the cut-zero supports refute the k-Lindelöf property. -/
theorem not_kLindelof (h : Complete (branches (X := X))) : ¬CountableSubcover .compact X := by
  classical
  intro _
  let f (B : Branch X) := B.supportᶜ
  let D : Set (Branch X) := {B ∈ branches | B.cut = 0}
  let U := f '' D
  have ho : Legal .compact U := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · obtain ⟨B, hB, ht, _⟩ := misses_branch h isCompact_empty
      exact ⟨_, mem_image_of_mem f (show B ∈ D from ⟨hB, ht⟩)⟩
    · rintro _ ⟨B, hB, rfl⟩
      exact (isClosed_support hB.1).isOpen_compl
    · rintro _ ⟨B, _, he⟩
      obtain ⟨x, hx⟩ := B.upper_infinite.nonempty
      have hx' : x ∈ f B := he.symm ▸ mem_univ x
      exact hx' (.inr hx)
    intro K hK
    obtain ⟨B, hB, ht, hK'⟩ := misses_branch h hK
    exact ⟨_, ⟨B, ⟨hB, ht⟩, rfl⟩, hK'⟩
  obtain ⟨V, hv, hc, hcov⟩ := CountableSubcover.out U ho
  have hpre (v) (h : v ∈ V) : ∃ B ∈ D, f B = v := hv h
  have : Nonempty (Branch X) := ⟨(misses_branch h isCompact_empty).choose⟩
  choose! g hg hg' using hpre
  have hsub : g '' V ⊆ branches := by
    rintro _ ⟨v, h, rfl⟩
    exact (hg v h).1
  obtain ⟨B, hB, hm⟩ := h.meets _ hsub (hc.image g)
  obtain ⟨v, hv, hV⟩ := hcov _ (compact_support hB)
  obtain ⟨x, hx, hx'⟩ := hm (g v) (mem_image_of_mem _ hv) (hg v hv).2
  have he : x ∈ f (g v) := by rw [hg' v hv]; exact hV hx
  exact he hx'

end TopologyByExample.SplitBranch
