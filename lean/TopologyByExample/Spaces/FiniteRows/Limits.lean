/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteRows.Countability
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Compactness, interiors and countable dense sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRows

universe u v

variable {X : Type u} [TopologicalSpace X] {I : Type v} {p : X → I}

namespace Rows

/-- Binary intersections of compact sets are compact, without any
saturation requirement. -/
theorem coherent (h : Rows p) : CoherentSpace X := by
  refine ⟨fun K L hk _ _ _ ↦ (h.compact_iff _).mpr fun i ↦ ?_⟩
  exact (h.row_finite hk i).subset fun _ hx ↦ ⟨hx.1.1, hx.2⟩

/-- Infinitely many infinite rows force every compact subset to have
empty interior. -/
theorem nowhere (h : Rows p) (hi : (large p).Infinite) : NowhereLocallyCompactSpace X := by
  refine ⟨fun K hk ↦ eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  refine hi (((h _).mp isOpen_interior ⟨x, hx⟩).subset ?_)
  intro i hm
  by_contra hn
  exact hm ((h.row_finite hk i).subset (fun y hy ↦
    ⟨interior_subset (by_contra fun he ↦ hn ⟨y, he, hy⟩), hy⟩))

/-- For a nonempty space, the converse holds as well. -/
theorem nowhere_iff (h : Rows p) [Nonempty X] :
    NowhereLocallyCompactSpace X ↔ (large p).Infinite := by
  refine ⟨fun hn hf ↦ ?_, h.nowhere⟩
  rcases (range p).finite_or_infinite with hr | hr
  · have := h.discrete hr
    obtain ⟨x⟩ := ‹Nonempty X›
    have he := hn.out _ (isCompact_singleton (x := x))
    rw [(isOpen_discrete _).interior_eq] at he
    exact (singleton_nonempty _).ne_empty he
  have ho : IsOpen (smallPart p) := by
    apply (h _).mpr
    intro _
    refine hf.subset ?_
    rintro _ ⟨x, hx, rfl⟩
    exact by_contra hx
  have he := hn.out _ h.compact_smallPart
  rw [ho.interior_eq] at he
  apply hr
  refine hf.subset ?_
  rintro _ ⟨x, rfl⟩
  by_contra hx
  exact (show x ∉ smallPart p by rw [he]; simp) hx

/-- An infinite row and infinitely many occupied rows obstruct countable
dense homogeneity. Add an infinite sequence from that row to a countable
compact dense set. -/
theorem not_cdh (h : Rows p) (hi : (range p).Infinite) (hl : (large p).Nonempty) :
    ¬CountableDenseHomogeneousSpace X := by
  intro hd
  obtain ⟨D, hc, hD, hk⟩ := h.transversal hi
  obtain ⟨i, hi⟩ := hl
  obtain ⟨A, ha, hcount, hinf⟩ := Set.Infinite.exists_subset_countable_infinite hi
  obtain ⟨e, he⟩ := hd.out D (D ∪ A) hc hD (hc.union hcount) (hD.mono subset_union_left)
  have ht := hk.image e.continuous
  rw [he] at ht
  exact hinf ((h.row_finite ht i).subset (fun _ hx ↦ ⟨Or.inr hx, ha hx⟩))

end Rows

end TopologyByExample.FiniteRows
