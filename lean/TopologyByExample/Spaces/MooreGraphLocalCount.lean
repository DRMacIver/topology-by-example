/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphOpenCovers
public import TopologyByExample.Spaces.MooreGraphComponents
public import TopologyByExample.Spaces.MooreGraphMetric
public import TopologyByExample.Spaces.MooreGraphCount
public import TopologyByExample.Theorems.LocalProperties

/-!
# Metric consequences of countable stars

If one countable star is chosen at each vertex, the graph of
intersections has countable degree. Numbering its components gives
a disjoint refinement of the chosen stars.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Data

open Set Topology TopologicalSpace Space

variable {V : Type} (A : Data V)

/-- One countable star at every vertex suffices. -/
theorem locallyCountable_iff :
    LocallyCountableSpace A.Space ↔ ∀ x, ∃ k, (A.star x k).Countable := by
  constructor
  · intro h x
    obtain ⟨U, hu, hc⟩ := h.out (vertex x)
    obtain ⟨W, hs, hw, hp⟩ := mem_nhds_iff.mp hu
    obtain ⟨k, hk⟩ := star_of_open hw hp
    exact ⟨k, hc.mono (hk.trans hs)⟩
  intro h
  constructor
  rintro (x | e)
  · obtain ⟨k, hk⟩ := h x
    exact ⟨_, (A.isOpen_star x k).mem_nhds (vertex_mem_star.mpr rfl), hk⟩
  exact ⟨_, (A.isOpen_edge e).mem_nhds rfl, countable_singleton _⟩

private theorem avoid_finite (x : V) (F : Set V) (hf : F.Finite) (hx : x ∉ F) :
    ∃ k, ∀ y ∈ F, ∀ m, Disjoint (A.star x k) (A.star y m) := by
  have := hf.to_subtype
  choose n hn using fun y : F ↦ A.avoid
    (show x ≠ y.val from ne_of_mem_of_not_mem y.property hx |>.symm)
  obtain ⟨k, hk⟩ := (finite_range n).bddAbove
  exact ⟨k, fun y hy m ↦ (hn ⟨y, hy⟩ m).mono_left (star_anti (hk (mem_range_self _)))⟩

/-- A locally countable graph space is metrizable. -/
theorem metrizable_of_locallyCountable (h : LocallyCountableSpace A.Space) :
    MetrizableSpace A.Space := by
  choose t ht using A.locallyCountable_iff.mp h
  let R (x y : V) := (A.star x (t x) ∩ A.star y (t y)).Nonempty
  have hs (x y : V) (h : R x y) : R y x := by
    obtain ⟨p, hp, hq⟩ := h
    exact ⟨p, hq, hp⟩
  have hc (x : V) : {y | R x y}.Countable := by
    refine ((ht x).biUnion fun p _ ↦
      ((A.finite_cells 0 p).countable.preimage A.vertex_injective)).mono ?_
    rintro y ⟨p, hp, hq⟩
    exact mem_iUnion₂.mpr ⟨p, hp, star_anti (Nat.zero_le _) hq⟩
  obtain ⟨r, hr, hf⟩ := finite_earlier hs hc
  choose u hu using fun x ↦ A.avoid_finite x _ (hf x) fun h ↦ (lt_irrefl _ h.2)
  let f (x : V) := max (t x) (u x)
  refine A.metrizable_iff.mpr ⟨f, fun e _ _ ↦ ?_⟩
  by_contra! h
  have hl : edge e ∈ A.star e.left (f e.left) := edge_mem_star.mpr (.inl ⟨rfl, h.1⟩)
  have hd : edge e ∈ A.star e.right (f e.right) := edge_mem_star.mpr (.inr ⟨rfl, h.2⟩)
  have he : R e.left e.right :=
    ⟨edge e, star_anti (le_max_left _ _) hl, star_anti (le_max_left _ _) hd⟩
  rcases lt_or_gt_of_ne (mt (hr _ _ he) e.ne) with hlt | hlt
  · exact disjoint_left.mp (hu _ _ ⟨hs _ _ he, hlt⟩ _)
      (star_anti (le_max_right _ _) hd) hl
  exact disjoint_left.mp (hu _ _ ⟨he, hlt⟩ _)
    (star_anti (le_max_right _ _) hl) hd

theorem metrizable_of_countable (h : Countable V) : MetrizableSpace A.Space := by
  have := A.countable_iff.mpr h
  exact A.metrizable_of_locallyCountable ⟨fun _ ↦ ⟨univ, Filter.univ_mem, countable_univ⟩⟩

theorem locallyMetrizable : LocallyMetrizableSpace A.Space := by
  constructor
  intro p
  refine ⟨_, (A.cell_open 0 p).1.mem_nhds (A.cell_open 0 p).2, Separated.metrizable ?_⟩
  refine ⟨fun _ ↦ 0, fun e hl hr ↦ ?_⟩
  cases p with
  | vertex x =>
    exact (e.ne ((show e.left = x from hl).trans (show e.right = x from hr).symm)).elim
  | edge d => cases mem_singleton_iff.mp hl

end TopologyByExample.MooreGraphs.Data
