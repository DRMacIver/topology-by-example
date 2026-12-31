/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsClosed
public import TopologyByExample.Theorems.AlphaProductsHalf
public import TopologyByExample.Slices.Dispersion.Wedges
import all TopologyByExample.Theorems.AlphaProductsHalf
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The intermediate property on closed unions

The two pieces must agree on which infinitely many rows to almost contain.
Pass to an infinite subset for the first piece and then thin it for the second.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  {f : Y → X} {g : Z → X} {x : X} {s : ℕ → Set X}

private theorem half_trace (hf : IsClosedEmbedding f) (h : Space .half Y)
    (hs : ∀ n, (s n).Countable ∧ (s n).Infinite ∧ Converges x (s n))
    (hd : Pairwise (Disjoint on s)) {J : Set ℕ} (hj : J.Infinite) :
    ∃ I ⊆ J, I.Infinite ∧ ∃ A : Set X, Converges x A ∧
      ∀ n ∈ I, ((s n ∩ range f) \ A).Finite := by
  by_cases hx : x ∈ range f
  · obtain ⟨y, rfl⟩ := hx
    obtain ⟨I, hi, hi', A, ha, hit⟩ := half_rows h y (fun n ↦ f ⁻¹' s n)
      (fun n ↦ ⟨(hs n).1.preimage hf.injective, (hs n).2.2.trace hf.isEmbedding⟩)
      (fun _ _ h ↦ (hd h).preimage _) hj
    refine ⟨I, hi, hi', f '' A, ha.map hf.continuous, fun n hn ↦ ?_⟩
    apply ((hit n hn).image f).subset
    rintro _ ⟨⟨hz, y, rfl⟩, hn⟩
    exact ⟨y, ⟨hz, fun hy ↦ hn (mem_image_of_mem _ hy)⟩, rfl⟩
  refine ⟨J, Subset.rfl, hj, ∅, fun _ _ ↦ finite_empty.sdiff, fun n _ ↦ ?_⟩
  exact ((hs n).2.2 _ (hf.isClosed_range.isOpen_compl.mem_nhds hx)).subset
    fun _ h ↦ ⟨h.1.1, fun hh ↦ hh h.1.2⟩

/-- A union of two closed α₁.₅ spaces has α₁.₅. -/
theorem half_closed (hf : IsClosedEmbedding f) (hg : IsClosedEmbedding g)
    (hu : range f ∪ range g = univ) (hy : Space .half Y) (hz : Space .half Z) :
    Space .half X := by
  constructor
  intro x s hs hd
  obtain ⟨J, -, hj, A, ha, hA⟩ := half_trace hf hy hs (hd rfl) infinite_univ
  obtain ⟨I, hi, hi', B, hb, hB⟩ := half_trace hg hz hs (hd rfl) hj
  let C := (⋃ n, s n) ∩ (A ∪ B)
  have cap (n : ℕ) (hn : n ∈ I) : (s n \ C).Finite := by
    refine ((hA n (hi hn)).union (hB n hn)).subset fun z hz ↦ ?_
    have hm := subset_iUnion s n hz.1
    exact (hu.symm.subset (mem_univ z)).imp
      (fun h ↦ ⟨⟨hz.1, h⟩, fun hh ↦ hz.2 ⟨hm, .inl hh⟩⟩)
      (fun h ↦ ⟨⟨hz.1, h⟩, fun hh ↦ hz.2 ⟨hm, .inr hh⟩⟩)
  obtain ⟨n, hn⟩ := hi'.nonempty
  refine ⟨C, inter_subset_left, (countable_iUnion fun n ↦ (hs n).1).mono inter_subset_left,
    fun h ↦ (hs n).2.1 (.of_sdiff (cap n hn) h), ?_, hi'.mono cap⟩
  exact fun U hm ↦ ((ha U hm).union (hb U hm)).subset fun _ h ↦
    h.1.2.imp (fun h' ↦ ⟨h', h.2⟩) fun h' ↦ ⟨h', h.2⟩

/-- Every α-property is preserved and reflected by wedging at two closed points. -/
theorem wedgeAt_all {k : Kind} {y : Y} {z : Z} (hy : IsClosed ({y} : Set Y))
    (hz : IsClosed ({z} : Set Z)) :
    Space k (WedgeAt Y Z y z) ↔ Space k Y ∧ Space k Z := by
  cases k with
  | one =>
    rw [← Pilot.alphaOne_iff, ← Pilot.alphaOne_iff, ← Pilot.alphaOne_iff]
    exact PilotBridge.wedge_alpha_iff hy hz
  | half =>
    have hf := WedgeAt.isClosedEmbedding_inl (x₀ := y) hz
    have hg := WedgeAt.isClosedEmbedding_inr (y₀ := z) hy
    exact ⟨fun _ ↦ ⟨of_embedding hf.isEmbedding, of_embedding hg.isEmbedding⟩,
      fun h ↦ half_closed hf hg WedgeAt.range_inl_union_range_inr h.1 h.2⟩
  | two => exact wedgeAt_iff (.inl rfl) hy hz
  | three => exact wedgeAt_iff (.inr (.inl rfl)) hy hz
  | four => exact wedgeAt_iff (.inr (.inr rfl)) hy hz

open ClosedPointWedge in
/-- The α₁.₅ property of the canonical closed-point wedge. -/
theorem half_wedge_iff [hy : HasClosedPoint Y] [hz : HasClosedPoint Z] :
    Space .half (ClosedPointWedge Y Z) ↔ Space .half Y ∧ Space .half Z :=
  (space_iff equivWedgeAt).trans (wedgeAt_all (isClosed_canonicalBasepoint hy)
    (isClosed_canonicalBasepoint hz))

end TopologyByExample.Alpha
