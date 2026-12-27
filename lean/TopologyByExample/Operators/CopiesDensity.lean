/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IsolatedComplement
public import TopologyByExample.Theorems.DenseSetStructure
import Mathlib.Tactic.TypeStar

/-!
# Dense families of clopen copies

In an extension by clopen copies, the old points may all lie in the closure
of even a single point repeated in every copy. This gives a strong necessary
condition for the extension to be nodec.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X N Y ι : Type*} [TopologicalSpace X] [TopologicalSpace N] [TopologicalSpace Y]

/-- A closed copy of the original space and disjoint clopen copies of a second
space. Every Gδ meeting the first space contains a whole clopen copy. -/
structure CocountableCopyFamily (b : X → Y) (f : ι → N → Y) : Prop where
  /-- The original space is a closed subspace. -/
  base : IsClosedEmbedding b
  /-- Each new copy is an open subspace. -/
  opened : ∀ i, IsOpenEmbedding (f i)
  /-- Each new copy is a closed subspace. -/
  closed : ∀ i, IsClosedEmbedding (f i)
  /-- The copies are outside the original space. -/
  apart : ∀ x i n, b x ≠ f i n
  /-- Distinct copies are disjoint. -/
  index : ∀ i j n m, f i n = f j m → i = j
  /-- All points have been accounted for. -/
  cover : ∀ y, y ∈ range b ∨ ∃ i, y ∈ range (f i)
  /-- Countable intersections of neighbourhoods contain a whole new copy. -/
  whole : ∀ G : Set Y, IsGδ G → ∀ x, b x ∈ G → ∃ i, ∀ n, f i n ∈ G

namespace CocountableCopyFamily

variable {b : X → Y} {f : ι → N → Y}

/-- Repeat a subset in every new copy. -/
def repeatSet (f : ι → N → Y) (A : Set N) : Set Y := ⋃ i, f i '' A

/-- The repeated set has the original subset as its trace in each new copy. -/
theorem trace (h : CocountableCopyFamily b f) (i : ι) (A : Set N) :
    f i ⁻¹' repeatSet f A = A := by
  ext n
  constructor
  · intro hn
    obtain ⟨j, m, hm, he⟩ := mem_iUnion.mp hn
    obtain rfl := h.index _ _ _ _ he
    exact (h.opened _).injective he ▸ hm
  exact fun hn ↦ mem_iUnion.mpr ⟨i, n, hn, rfl⟩

/-- A repeated set misses every original point. -/
theorem outside (h : CocountableCopyFamily b f) (A : Set N) (x : X) :
    b x ∉ repeatSet f A := by
  intro hx
  obtain ⟨i, n, _, he⟩ := mem_iUnion.mp hx
  exact h.apart x i n he.symm

/-- Disjoint subsets remain disjoint when repeated. -/
theorem repeat_disjoint (h : CocountableCopyFamily b f) {A B : Set N} (hd : Disjoint A B) :
    Disjoint (repeatSet f A) (repeatSet f B) := by
  refine disjoint_left.mpr fun y hy hz ↦ ?_
  obtain ⟨i, n, hn, rfl⟩ := mem_iUnion.mp hy
  have hm : n ∈ f i ⁻¹' repeatSet f B := hz
  rw [h.trace] at hm
  exact disjoint_left.mp hd hn hm

variable [Nonempty N]

/-- Every nonempty open set meets at least one new copy. -/
theorem meets (h : CocountableCopyFamily b f) {U : Set Y} (hu : IsOpen U) (hn : U.Nonempty) :
    ∃ i, (f i ⁻¹' U).Nonempty := by
  obtain ⟨y, hy⟩ := hn
  rcases h.cover y with ⟨x, rfl⟩ | ⟨i, n, rfl⟩
  · obtain ⟨i, hi⟩ := h.whole U hu.isGδ x hy
    exact ⟨i, Classical.arbitrary N, hi _⟩
  exact ⟨i, n, hy⟩

/-- The new copies detect density. -/
theorem dense (h : CocountableCopyFamily b f) {A : Set Y} (hd : ∀ i, Dense (f i ⁻¹' A)) :
    Dense A := by
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  obtain ⟨i, hi⟩ := h.meets hu hn
  obtain ⟨n, hn, hm⟩ := dense_iff_inter_open.mp (hd i) _
    (hu.preimage (h.opened i).continuous) hi
  exact ⟨f i n, hn, hm⟩

/-- The complement of the original space is dense. -/
theorem dense_compl (h : CocountableCopyFamily b f) : Dense (range b)ᶜ := by
  apply h.dense
  intro i
  refine dense_univ.mono ?_
  rintro n _ ⟨x, he⟩
  exact h.apart x i n he

/-- Repeating a dense subset gives a dense subset of the extension. -/
theorem repeat_dense (h : CocountableCopyFamily b f) {A : Set N} (ha : Dense A) :
    Dense (repeatSet f A) :=
  h.dense fun i ↦ by rwa [h.trace]

/-- Repeating a nowhere dense subset gives a nowhere dense subset of the extension. -/
theorem repeat_nowhereDense (h : CocountableCopyFamily b f) {A : Set N} (ha : IsNowhereDense A) :
    IsNowhereDense (repeatSet f A) := by
  change interior _ = ∅
  by_contra hn
  obtain ⟨i, hi⟩ := h.meets isOpen_interior (ne_empty_iff_nonempty.mp hn)
  have ho := h.opened i
  rw [ho.isOpenMap.preimage_interior_eq_interior_preimage ho.continuous,
    ho.isOpenMap.preimage_closure_eq_closure_preimage ho.continuous,
    h.trace, show interior (closure A) = ∅ from ha] at hi
  exact not_nonempty_empty hi

variable [Nonempty X]

omit [Nonempty N] in
/-- When the original space is nonempty there is at least one copy. -/
theorem inhabited (h : CocountableCopyFamily b f) : Nonempty ι :=
  ⟨(h.whole univ isOpen_univ.isGδ (Classical.arbitrary X) trivial).choose⟩

/-- Isolated points are dense exactly when they are dense in a new copy. -/
theorem denseIsolated_iff (h : CocountableCopyFamily b f) :
    DenseIsolatedPoints Y ↔ DenseIsolatedPoints N := by
  refine ⟨DenseIsolatedPoints.of_isOpenEmbedding (h.opened h.inhabited.some), fun hd ↦ ?_⟩
  apply h.dense
  intro i
  refine Dense.mono ?_ hd
  intro n hn
  change IsOpen ({f i n} : Set Y)
  rw [← image_singleton]
  exact (h.opened i).isOpenMap _ hn

/-- Resolvability agrees with resolvability of a new copy. -/
theorem resolvable_iff (h : CocountableCopyFamily b f) : ResolvableSpace Y ↔ ResolvableSpace N := by
  refine ⟨ResolvableSpace.of_isOpenMap (h.opened h.inhabited.some).isOpenMap, ?_⟩
  rintro ⟨A, B, ha, hb, hd⟩
  exact ⟨_, _, h.repeat_dense ha, h.repeat_dense hb, h.repeat_disjoint hd⟩

/-- The half separation axiom requires T₁ at the original points. -/
theorem tHalf_iff (h : CocountableCopyFamily b f) : THalfSpace Y ↔ T1Space X ∧ THalfSpace N := by
  constructor
  · intro ht
    have ho := h.opened h.inhabited.some
    refine ⟨⟨fun x ↦ ?_⟩, ht.of_injective ho.injective ho.continuous⟩
    have hc := (ht (b x)).resolve_left fun he ↦
      h.dense_compl.mem_of_isOpen_singleton he (mem_range_self _)
    rw [← preimage_image_eq {x} h.base.injective, image_singleton]
    exact hc.preimage h.base.continuous
  rintro ⟨_, ht⟩ y
  rcases h.cover y with ⟨x, rfl⟩ | ⟨i, n, rfl⟩
  · rw [← image_singleton]
    exact Or.inr (h.base.isClosedMap _ isClosed_singleton)
  rw [← image_singleton]
  exact (ht n).imp ((h.opened i).isOpenMap _) ((h.closed i).isClosedMap _)

/-- The nodec condition amounts to a discrete original space and new copies
with the partition topology. -/
theorem nodec_iff (h : CocountableCopyFamily b f) :
    NodecSpace Y ↔ DiscreteTopology X ∧ PartitionTopologySpace N := by
  constructor
  · intro hn
    refine ⟨hn.discrete_of_embedding h.base.isEmbedding h.dense_compl h.base.isClosed_range,
      PartitionTopologySpace.of_no_nowhereDense_singletons fun n ha ↦ ?_⟩
    have hc := hn _ (h.repeat_nowhereDense ha)
    let x := Classical.arbitrary X
    obtain ⟨i, hi⟩ := h.whole _ hc.isOpen_compl.isGδ x (h.outside _ x)
    exact hi n (mem_iUnion.mpr ⟨i, n, rfl, rfl⟩)
  rintro ⟨_, _⟩ A ha
  have hs : A ⊆ range b := by
    intro y hy
    rcases h.cover y with he | ⟨i, n, rfl⟩
    · exact he
    have ho := h.opened i
    have hv : IsNowhereDense (f i ⁻¹' A) := by
      rw [IsNowhereDense, ← ho.isOpenMap.preimage_closure_eq_closure_preimage ho.continuous,
        ← ho.isOpenMap.preimage_interior_eq_interior_preimage ho.continuous,
        show interior (closure A) = ∅ from ha, preimage_empty]
    have he := PartitionTopologySpace.empty_of_nowhereDense hv
    exact (eq_empty_iff_forall_notMem.mp he n hy).elim
  have hc := h.base.isClosedMap (b ⁻¹' A) (isClosed_discrete _)
  rwa [image_preimage_eq_of_subset hs] at hc

/-- Both constituent spaces must be discrete for submaximality. -/
theorem submaximal_iff (h : CocountableCopyFamily b f) :
    SubmaximalSpace Y ↔ DiscreteTopology X ∧ DiscreteTopology N := by
  constructor
  · intro hs
    obtain ⟨hd, _⟩ := h.nodec_iff.mp hs.nodec
    refine ⟨hd, discreteTopology_iff_isOpen_singleton.mpr fun n ↦ ?_⟩
    rcases (h.tHalf_iff.mp hs.tHalf).2 n with ho | hc
    · exact ho
    exact isClosed_compl_iff.mp (PartitionTopologySpace.closed _ hc.isOpen_compl)
  rintro ⟨hd, _⟩
  refine SubmaximalSpace.of_isClosedEmbedding h.base (fun y hy ↦ ?_) hd
  obtain ⟨i, n, rfl⟩ := (h.cover y).resolve_left hy
  rw [← image_singleton]
  exact (h.opened i).isOpenMap _ (isOpen_discrete _)

end CocountableCopyFamily

end TopologyByExample
