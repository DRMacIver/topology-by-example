/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinPosition
public import TopologyByExample.Spaces.JonesGraphRecursion

/-!
# Unions of chains of partial colourings

Two earlier requirements both hold at the later of their two stages.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open Cardinal

namespace Position

variable {I : Type} [LinearOrder I] [Nonempty I] {q : I → Position}

omit [Nonempty I] in
theorem group_directed (h : Monotone q) : Directed (· ≤ ·) (fun i ↦ (q i).G) :=
  fun i j ↦ ⟨max i j, (h (le_max_left _ _)).2.2, (h (le_max_right _ _)).2.2⟩

theorem union_stable (h : Monotone q) (A : Position → Set V)
    (ha : ∀ p, Stable p.G (A p)) (hm : Monotone A) :
    Stable (⨆ i, (q i).G) (⋃ i, A (q i)) := by
  intro g hg x hx
  obtain ⟨i, hi⟩ := (Subgroup.mem_iSup_of_directed (group_directed h)).mp hg
  obtain ⟨j, hj⟩ := mem_iUnion.mp hx
  have hg' := (h (le_max_left i j)).2.2 hi
  exact mem_iUnion.mpr ⟨max i j, ha _ _ hg' (hm (h (le_max_right i j)) hj)⟩

omit [Nonempty I] in
theorem union_disjoint (h : Monotone q) :
    Disjoint (⋃ i, (q i).P) (⋃ i, (q i).Q) := by
  apply disjoint_left.mpr
  intro x hx hy
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  obtain ⟨j, hj⟩ := mem_iUnion.mp hy
  exact disjoint_left.mp (q (max i j)).disjoint ((h (le_max_left _ _)).1 hi)
    ((h (le_max_right _ _)).2.1 hj)

theorem upper : JonesGraph.UpperBounds size := by
  intro I _ _ q h
  have he : Admissible (⨆ i, (q i).G) := by
    intro g hg
    obtain ⟨i, hi⟩ := (Subgroup.mem_iSup_of_directed (group_directed h)).mp hg
    exact (q i).good _ hi
  let p : Position :=
    ⟨⋃ i, (q i).P, ⋃ i, (q i).Q, ⨆ i, (q i).G, he,
      union_stable h P pos (fun _ _ hh ↦ hh.1),
      union_stable h Q neg (fun _ _ hh ↦ hh.2.1), union_disjoint h⟩
  refine ⟨p, fun i ↦ ⟨subset_iUnion (fun j ↦ (q j).P) i,
    subset_iUnion (fun j ↦ (q j).Q) i, le_iSup (fun j ↦ (q j).G) i⟩, ?_⟩
  intro κ hk hi hm
  rw [size_le]
  have hc i := size_le.mp (hm i)
  refine ⟨(mk_iUnion_le _).trans (mul_le_of_le hk hi (ciSup_le' fun i ↦ (hc i).1)),
    (mk_iUnion_le _).trans (mul_le_of_le hk hi (ciSup_le' fun i ↦ (hc i).2.1)), ?_⟩
  change #((↑(⨆ i, (q i).G : Subgroup Motion) : Set Motion)) ≤ κ
  rw [Subgroup.coe_iSup_of_directed (group_directed h)]
  exact (mk_iUnion_le _).trans (mul_le_of_le hk hi (ciSup_le' fun i ↦ (hc i).2.2))

end Position

end TopologyByExample.VerticalBernstein
