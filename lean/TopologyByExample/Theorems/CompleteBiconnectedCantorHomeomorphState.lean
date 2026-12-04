/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCantorHomeomorphClopens

/-!
# Finite relative homeomorphism states and point extensions

A state retains a compact partial matching with thin projections, a finite
clopen correspondence, and exact agreement of the prescribed dense sets.
Both kinds of information extend while preserving the previous state.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample.ClopenPatterns

namespace TopologyByExample.Conj5CantorHomeomorph

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A compact partial point matching together with a finite compatible clopen correspondence. -/
structure MatchingState (D : Set X) (E : Set Y) where
  /-- The compact graph of the partial matching. -/
  graph : Set (X × Y)
  /-- The graph is compact. -/
  compact_graph : IsCompact graph
  /-- No source point is assigned two values. -/
  fst_inj : Set.InjOn Prod.fst graph
  /-- No target point is assigned two antecedents. -/
  snd_inj : Set.InjOn Prod.snd graph
  /-- The prescribed source set is nowhere dense. -/
  fst_thin : IsNowhereDense (Prod.fst '' graph)
  /-- The prescribed target set is nowhere dense. -/
  snd_thin : IsNowhereDense (Prod.snd '' graph)
  /-- Membership of the prescribed dense sets agrees on the graph. -/
  dense_agree : ∀ p ∈ graph, p.1 ∈ D ↔ p.2 ∈ E
  /-- The paired clopens. -/
  pairs : Set (Clopens X × Clopens Y)
  /-- Only finitely many pairs have been chosen. -/
  finite_pairs : pairs.Finite
  /-- Every finite Boolean pattern is preserved. -/
  corresponds : Corresponds pairs
  /-- The clopens agree at every prescribed point pair. -/
  respects : Respects pairs graph

namespace MatchingState

variable {D : Set X} {E : Set Y}

/-- Reverse a matching state and its two clopen families. -/
def swap (s : MatchingState D E) : MatchingState E D where
  graph := Prod.swap '' s.graph
  compact_graph := s.compact_graph.image continuous_swap
  fst_inj := by
    rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ hpq
    exact congrArg Prod.swap (s.snd_inj hp hq hpq)
  snd_inj := by
    rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ hpq
    exact congrArg Prod.swap (s.fst_inj hp hq hpq)
  fst_thin := by simpa [image_image, Function.comp_def] using s.snd_thin
  snd_thin := by simpa [image_image, Function.comp_def] using s.fst_thin
  dense_agree := by
    rintro _ ⟨p, hp, rfl⟩
    exact (s.dense_agree p hp).symm
  pairs := Prod.swap '' s.pairs
  finite_pairs := s.finite_pairs.image _
  corresponds := s.corresponds.swap
  respects := by
    rintro _ ⟨C, hC, rfl⟩ _ ⟨p, hp, rfl⟩
    exact (s.respects C hC p hp).symm

variable [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y]
  [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [PerfectSpace X] [PerfectSpace Y]

omit [T2Space X] [ZeroDimensionalSpace X] [PerfectSpace X] in
/-- Add a prescribed source clopen without changing the point matching. -/
theorem extend_left_clopen (s : MatchingState D E) (U : Clopens X) :
    ∃ t : MatchingState D E, s.pairs ⊆ t.pairs ∧ t.graph = s.graph ∧
      ∃ V, (U, V) ∈ t.pairs := by
  obtain ⟨V, hV, hVK⟩ := extend_left_relative s.corresponds s.finite_pairs
    s.compact_graph s.snd_inj s.snd_thin s.respects U
  let t : MatchingState D E := { s with
    pairs := insert (U, V) s.pairs
    finite_pairs := s.finite_pairs.insert _
    corresponds := hV
    respects := hVK }
  exact ⟨t, subset_insert _ _, rfl, V, mem_insert _ _⟩

omit [T2Space Y] [ZeroDimensionalSpace Y] [PerfectSpace Y] in
/-- Add a prescribed target clopen without changing the point matching. -/
theorem extend_right_clopen (s : MatchingState D E) (V : Clopens Y) :
    ∃ t : MatchingState D E, s.pairs ⊆ t.pairs ∧ t.graph = s.graph ∧
      ∃ U, (U, V) ∈ t.pairs := by
  obtain ⟨t, ht, hgraph, U, hU⟩ := s.swap.extend_left_clopen V
  refine ⟨t.swap, ?_, ?_, U, ?_⟩
  · intro C hC
    exact ⟨C.swap, ht ⟨C, hC, rfl⟩, Prod.swap_swap C⟩
  · change Prod.swap '' t.graph = s.graph
    rw [hgraph]
    simp [swap, image_image]
  · exact ⟨(V, U), hU, rfl⟩

omit [CompactSpace X] [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] in
/-- Add a source dense-set point, choosing its partner in the correct unused target atom. -/
theorem extend_left_point (hE : Dense E) (s : MatchingState D E) {x : X} (hx : x ∈ D) :
    ∃ t : MatchingState D E, t.pairs = s.pairs ∧ s.graph ⊆ t.graph ∧
      x ∈ Prod.fst '' t.graph := by
  classical
  by_cases hxK : x ∈ Prod.fst '' s.graph
  · exact ⟨s, rfl, subset_rfl, hxK⟩
  let : Finite s.pairs := s.finite_pairs.to_subtype
  let A (i : s.pairs) := i.val.1
  let B (i : s.pairs) := i.val.2
  let H := fibre B (signature A x)
  have hHo : IsOpen H := (isClopen_fibre_finite B (signature A x)).isOpen
  have hHn : H.Nonempty := s.corresponds.samePatterns.exists_signature x
  have hFc := (s.compact_graph.image continuous_snd).isClosed
  have hd := (isClosed_isNowhereDense_iff_compl.mp ⟨hFc, s.snd_thin⟩).2
  have hne := hd.inter_open_nonempty H hHo hHn
  obtain ⟨y, hyE, hyH, hyK⟩ := hE.exists_mem_open (hHo.inter hFc.isOpen_compl) hne
  have hnot : (x, y) ∉ s.graph := fun h ↦ hxK ⟨(x, y), h, rfl⟩
  have hxThin : IsNowhereDense ({x} : Set X) :=
    (isClosed_isNowhereDense_iff_compl.mpr ⟨isOpen_compl_singleton, dense_compl_singleton x⟩).2
  have hyThin : IsNowhereDense ({y} : Set Y) :=
    (isClosed_isNowhereDense_iff_compl.mpr ⟨isOpen_compl_singleton, dense_compl_singleton y⟩).2
  have hres : Respects s.pairs (insert (x, y) s.graph) := by
    intro C hC p hp
    rcases mem_insert_iff.mp hp with rfl | hp
    · exact decide_eq_decide.mp (congrFun hyH.symm ⟨C, hC⟩)
    · exact s.respects C hC p hp
  let t : MatchingState D E := {
    graph := insert (x, y) s.graph
    compact_graph := s.compact_graph.insert _
    fst_inj := (injOn_insert hnot).mpr ⟨s.fst_inj, hxK⟩
    snd_inj := (injOn_insert hnot).mpr ⟨s.snd_inj, hyK⟩
    fst_thin := by simpa [image_insert_eq, union_singleton] using s.fst_thin.union hxThin
    snd_thin := by simpa [image_insert_eq, union_singleton] using s.snd_thin.union hyThin
    dense_agree := by
      intro p hp
      rcases mem_insert_iff.mp hp with rfl | hp
      · exact iff_of_true hx hyE
      · exact s.dense_agree p hp
    pairs := s.pairs
    finite_pairs := s.finite_pairs
    corresponds := s.corresponds
    respects := hres }
  exact ⟨t, rfl, subset_insert _ _, (x, y), mem_insert _ _, rfl⟩

omit [CompactSpace Y] [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] in
/-- Add a target dense-set point using the reversed construction. -/
theorem extend_right_point (hD : Dense D) (s : MatchingState D E) {y : Y} (hy : y ∈ E) :
    ∃ t : MatchingState D E, t.pairs = s.pairs ∧ s.graph ⊆ t.graph ∧
      y ∈ Prod.snd '' t.graph := by
  obtain ⟨t, ht, hgraph, p, hp, hpy⟩ := s.swap.extend_left_point hD hy
  refine ⟨t.swap, ?_, ?_, p.swap, ⟨p, hp, rfl⟩, hpy⟩
  · change Prod.swap '' t.pairs = s.pairs
    rw [ht]
    simp [swap, image_image]
  · intro p hp
    exact ⟨p.swap, hgraph ⟨p, hp, rfl⟩, Prod.swap_swap p⟩

end MatchingState
end TopologyByExample.Conj5CantorHomeomorph
