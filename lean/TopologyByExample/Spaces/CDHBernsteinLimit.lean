/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinPosition

/-!
# Unions of chains of partial colorings

Passing to the union retains each symmetry on both colors, including
points added at later stages.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.CDHBernstein

variable {V : Type} [TopologicalSpace V] {I : Type} [LinearOrder I]

namespace Position

private theorem preserves_union {f : I → Position V} (hf : Monotone f)
    (X : Position V → Set V) (hm : Monotone X) (hs : ∀ p, Preserves p.G (X p)) :
    Preserves (⋃ i, (f i).G) (⋃ i, X (f i)) := by
  intro g hg x
  obtain ⟨i, hi⟩ := mem_iUnion.mp hg
  simp only [mem_iUnion]
  constructor
  · rintro ⟨j, hj⟩
    have he : g ∈ (f (max i j)).G := (hf (le_max_left i j)).2.2 hi
    exact ⟨_, (hs _ g he x).mp (hm (hf (le_max_right i j)) hj)⟩
  · rintro ⟨j, hj⟩
    have he : g ∈ (f (max i j)).G := (hf (le_max_left i j)).2.2 hi
    exact ⟨_, (hs _ g he x).mpr (hm (hf (le_max_right i j)) hj)⟩

/-- The union of any nonempty increasing chain of positions is a position. -/
theorem upper [Nonempty I] {f : I → Position V} (hf : Monotone f) :
    ∃ p : Position V, (∀ i, f i ≤ p) ∧ ((∀ i, (f i).Small) → Countable I → p.Small) := by
  obtain ⟨a⟩ := ‹Nonempty I›
  have hd : Disjoint (⋃ i, (f i).X) (⋃ i, (f i).Y) := by
    apply disjoint_left.mpr
    intro x hx hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy
    exact disjoint_left.mp (f (max i j)).disjoint
      ((hf (le_max_left i j)).1 hi) ((hf (le_max_right i j)).2.1 hj)
  refine ⟨⟨⋃ i, (f i).X, ⋃ i, (f i).Y, ⋃ i, (f i).G,
    (f a).denseX.mono (subset_iUnion _ a), (f a).denseY.mono (subset_iUnion _ a), hd,
    preserves_union hf X (fun _ _ h ↦ h.1) stableX,
    preserves_union hf Y (fun _ _ h ↦ h.2.1) stableY⟩,
    fun i ↦ ⟨subset_iUnion (fun j ↦ (f j).X) i, subset_iUnion (fun j ↦ (f j).Y) i,
      subset_iUnion (fun j ↦ (f j).G) i⟩, ?_⟩
  intro h hI
  exact ⟨countable_iUnion fun i ↦ (h i).1, countable_iUnion fun i ↦ (h i).2.1,
    countable_iUnion fun i ↦ (h i).2.2⟩

end Position

end TopologyByExample.CDHBernstein
