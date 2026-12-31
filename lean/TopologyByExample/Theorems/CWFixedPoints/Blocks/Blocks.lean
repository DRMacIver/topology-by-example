/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Blocks.Cells

/-!
# Connectivity of the closed blocks

Each link witnesses an actual intersection of the two closed cells.
The class relation supplies chains of such intersections, giving path
connectedness within a whole block.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {X : Type} [TopologicalSpace X]

theorem mem_range_of_reach [T2Space X] {S : Type} [TopologicalSpace S] [CompactSpace S]
    {e : C(ℝ, X)} {w : C(S, X)} {x : ℝ} (hx : x ∈ reach e w) :
    e x ∈ range w := by
  by_contra hn
  have hu := ((isCompact_range w.continuous).isClosed.isOpen_compl.preimage
    e.continuous).mem_nhds (show x ∈ e ⁻¹' (range w)ᶜ from hn)
  obtain ⟨b, s, -, hb, hs⟩ := runs_of_mem hx hu
  exact hb 0 ⟨s 0, hs 0⟩

namespace Cells

variable (C : Cells X) {B D : Set C.H}

theorem block_nonempty (hb : B ∈ C.blocks) : B.Nonempty := by
  obtain ⟨i, rfl⟩ := hb
  exact ⟨i, Relation.EqvGen.refl _⟩

theorem block_eq (hb : B ∈ C.blocks) {i : C.H} (hi : i ∈ B) : C.block i = B := by
  obtain ⟨j, rfl⟩ := hb
  ext k
  exact ⟨fun h ↦ Relation.EqvGen.trans _ _ _ hi h,
    fun h ↦ Relation.EqvGen.trans _ _ _ (Relation.EqvGen.symm _ _ hi) h⟩

theorem blocks_disjoint (hb : B ∈ C.blocks) (hd : D ∈ C.blocks) (hne : B ≠ D) :
    Disjoint B D := by
  apply disjoint_left.mpr
  intro i hi hj
  exact hne ((C.block_eq hb hi).symm.trans (C.block_eq hd hj))

theorem block_closed (hb : B ∈ C.blocks) {i j : C.H} (hi : i ∈ B)
    (he : C.together i j) : j ∈ B := by
  rw [← C.block_eq hb hi]
  exact he

variable [T2Space X]

theorem link_meet {i j : C.H} (h : C.direct i j ∨ C.overlap i j) :
    ((C.disk i).whole ∩ (C.disk j).whole).Nonempty := by
  rcases h with ⟨-, b, s, -, he⟩ | ⟨e, x, hi, hj⟩
  · refine ⟨(C.disk i).chart (b 0), (C.disk i).cell_subset ?_,
      (C.disk j).wall_subset ⟨s 0, he 0⟩⟩
    rw [← (C.disk i).range_chart]
    exact mem_range_self _
  exact ⟨C.low.edge e x, (C.disk i).wall_subset (mem_range_of_reach hi),
    (C.disk j).wall_subset (mem_range_of_reach hj)⟩

theorem joined (hb : B ∈ C.blocks) {i j : C.H} (h : C.together i j) (hi : i ∈ B)
    {x y : X} (hx : x ∈ (C.disk i).whole) (hy : y ∈ (C.disk j).whole) :
    JoinedIn (C.body B) x y := by
  unfold together at h
  induction h generalizing x y with
  | rel i j he =>
    obtain ⟨z, hz, hz'⟩ := C.link_meet he
    have hj := C.block_closed hb hi (Relation.EqvGen.rel _ _ he)
    exact (((C.disk i).pathConnected.joinedIn _ hx _ hz).mono (C.whole_subset hi)).trans
      (((C.disk j).pathConnected.joinedIn _ hz' _ hy).mono (C.whole_subset hj))
  | refl i => exact ((C.disk i).pathConnected.joinedIn _ hx _ hy).mono (C.whole_subset hi)
  | symm i j he ih =>
    exact (ih (C.block_closed hb hi (Relation.EqvGen.symm _ _ he)) hy hx).symm
  | trans i j k he _ ih ih' =>
    obtain ⟨z, hz, -⟩ := (C.disk j).pathConnected
    exact (ih hi hx hz).trans (ih' (C.block_closed hb hi he) hz hy)

theorem pathConnected_body (hb : B ∈ C.blocks) : IsPathConnected (C.body B) := by
  obtain ⟨i, hi⟩ := C.block_nonempty hb
  obtain ⟨x, hx, -⟩ := (C.disk i).pathConnected
  refine ⟨x, C.whole_subset hi hx, ?_⟩
  intro y hy
  obtain ⟨j, hj, hy'⟩ := C.mem_body.mp hy
  have he : j ∈ C.block i := by rw [C.block_eq hb hi]; exact hj
  exact C.joined hb he hi hx hy'

end Cells

end TopologyByExample.FixedPointIndex
