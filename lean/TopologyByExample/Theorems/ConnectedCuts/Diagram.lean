/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Quotient

/-!
# A closed discrete matching in the square

The component of the young endpoint determines the row. One coordinate
of the old endpoint then determines the pair. This gives a continuous
decoder on the square and hence a closed embedding of the matching
indices, separately in each orientation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts.Fan

open Filter

/-- Row, side and column of an edge. -/
abbrev Edge := ℕ × Index

/-- The pair in forward order. -/
def forward (e : Edge) : Source × Source := (old e.1 e.2, young e.1 e.2)

/-- Read the old tag at the coordinate specified by the new component. -/
def readTag (p : Source × Source) : ℕ := p.1.2 (length (p.2.1 - 1))

theorem readTag_continuous : Continuous readTag := by
  refine continuous_iff_continuousAt.mpr fun p ↦ ?_
  have h : Continuous (fun q : Source × Source ↦ q.1.2 (length (p.2.1 - 1))) :=
    (continuous_apply _).comp (continuous_snd.comp continuous_fst)
  apply h.continuousAt.congr
  have ho : IsOpen {q : Source × Source | q.2.1 = p.2.1} :=
    (isOpen_discrete {p.2.1}).preimage (continuous_fst.comp continuous_snd)
  filter_upwards [ho.mem_nhds (show p ∈ {q : Source × Source | q.2.1 = p.2.1} from rfl)]
    with q hq
  change q.2.1 = p.2.1 at hq
  rw [readTag, hq]

theorem read_forward (e : Edge) : readTag (forward e) = tag e.1 e.2 :=
  old_tail _ le_rfl

theorem forward_embedding : IsClosedEmbedding forward := by
  refine closed_embedding_of_tag _ _ readTag_continuous ?_
  rintro ⟨n, i⟩ ⟨m, j⟩ h
  simp only [comp_apply, read_forward] at h
  exact Prod.ext (tag_inj h).1 (tag_inj h).2

/-- The ordered pairs of distinct representatives of the same class. -/
def diagram : Set (Source × Source) := {p | p.1 ≠ p.2 ∧ project p.1 = project p.2}

theorem diagram_eq : diagram = range forward ∪ range (Prod.swap ∘ forward) := by
  ext ⟨x, y⟩
  constructor
  · rintro ⟨hne, he⟩
    rcases project_eq.mp he with h | ⟨n, i, hx, hy⟩
    · exact (hne h).elim
    simp only [pair, mem_insert_iff, mem_singleton_iff] at hx hy
    rcases hx with rfl | rfl <;> rcases hy with rfl | rfl
    · exact (hne rfl).elim
    · exact .inl ⟨(n, i), rfl⟩
    · exact .inr ⟨(n, i), rfl⟩
    · exact (hne rfl).elim
  · rintro (⟨⟨n, i⟩, h⟩ | ⟨⟨n, i⟩, h⟩)
    · rw [← h]
      exact ⟨old_ne_young _ _ _ _, project_pair _ _⟩
    · rw [← h]
      exact ⟨(old_ne_young _ _ _ _).symm, (project_pair _ _).symm⟩

theorem diagram_closed_discrete : IsClosed diagram ∧ IsDiscrete diagram := by
  have hf := forward_embedding
  have hr : IsClosedEmbedding (Prod.swap ∘ forward) :=
    (Homeomorph.prodComm Source Source).isClosedEmbedding.comp hf
  rw [diagram_eq]
  exact ⟨hf.isClosed_range.union hr.isClosed_range,
    hf.isEmbedding.isInducing.isDiscrete_range.union hr.isEmbedding.isInducing.isDiscrete_range
      hf.isClosed_range hr.isClosed_range⟩

end TopologyByExample.ConnectedCuts.Fan
