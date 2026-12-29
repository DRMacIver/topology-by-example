/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Rounding
public import Mathlib.Topology.Connected.Basic

/-!
# A connected wall has connected face adjacency

Extend a colouring constant on edges to the open one-step balls
about the vertices. The possible roundings agree on intersections,
so two colours would separate the wall.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Grid

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t h : ℝ} {S T : Set X} {i j k : Axis} {d e : Dir}
  {v w u : Vertices π T h} {s : Steps (Vertices π T h)}

open Steps

theorem round_constant {β : Type*} (g : Grid π T h) (hs : IsPreconnected S)
    (hc : ∀ x ∈ S, ∃ v : Vertices π T h, dist v.val x < h) (p : Vertices π T h → β)
    (hp : ∀ ⦃x⦄ ⦃v w : Vertices π T h⦄, x ∈ S → dist v.val x < h → dist w.val x < h →
      p v = p w) (hv : v.val ∈ S) (hw : w.val ∈ S) : p v = p w := by
  by_contra hn
  let U (b : Prop) := ⋃ a : Vertices π T h, ⋃ (_ : p a = p v ↔ b), ball a.val h
  have ho (b : Prop) : IsOpen (U b) := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_ball
  have cover : S ⊆ U True ∪ U False := by
    intro x hx
    obtain ⟨a, ha⟩ := hc _ hx
    have hm : x ∈ ball a.val h := mem_ball.mpr ((dist_comm ..).trans_lt ha)
    by_cases he : p a = p v
    · exact .inl (mem_iUnion₂.mpr ⟨a, iff_true_intro he, hm⟩)
    exact .inr (mem_iUnion₂.mpr ⟨a, iff_false_intro he, hm⟩)
  obtain ⟨x, hx, h₁, h₂⟩ := hs _ _ (ho True) (ho False) cover
    ⟨v.val, hv, mem_iUnion₂.mpr ⟨v, iff_true_intro rfl, mem_ball_self g.pos⟩⟩
    ⟨w.val, hw, mem_iUnion₂.mpr ⟨w, iff_false_intro (Ne.symm hn), mem_ball_self g.pos⟩⟩
  obtain ⟨a, ha, ha'⟩ := mem_iUnion₂.mp h₁
  obtain ⟨b, hb, hb'⟩ := mem_iUnion₂.mp h₂
  have he := hp hx ((dist_comm ..).trans_lt (mem_ball.mp hb'))
    ((dist_comm ..).trans_lt (mem_ball.mp ha'))
  exact hb.mp (he.trans (ha.mpr trivial))

namespace Carried

local notation "Q" => Layout.marks (figures π T h S)

theorem nonempty (c : Carried π T h S) (hs : S.Nonempty) : Nonempty (Chosen Q) := by
  obtain ⟨x, hx⟩ := hs
  obtain ⟨v, hv⟩ := c.round hx
  have := c.grid.finite
  obtain ⟨s, hf⟩ := c.grid.mesh.exists_fits
  obtain ⟨_, ⟨j, u, rfl⟩, hh⟩ := (c.layout hf).some_quad
    (x := v) ((c.wall.model _).here.mp (c.vertex hx hv))
  exact ⟨⟨_, ((c.layout hf).panel _ _ _).mp hh⟩⟩

theorem joined (c : Carried π T h S) (hf : c.grid.mesh.Fits s) (hs : IsPreconnected S) :
    s.FaceJoined Q := by
  intro p hp
  have hl := c.layout hf
  have aux (v : Vertices π T h) :
      ∃ t, ∀ a : Chosen Q, s.onFace v a.val → t = p a := by
    by_cases he : ∃ a : Chosen Q, s.onFace v a.val
    · obtain ⟨a, ha⟩ := he
      exact ⟨p a, fun _ hb ↦ hl.same_vertex hp ha hb⟩
    exact ⟨0, fun a ha ↦ (he ⟨a, ha⟩).elim⟩
  choose q hq using aux
  have he (i v) (hi : s.edges Q i v) : q v = q (s i v) := by
    obtain ⟨a, ha⟩ := (edge_iff (e := (i, v))).mp hi
    exact (hq _ a ha.left).trans (hq _ a (ha.right hl.genuine)).symm
  intro a b
  rw [← hq _ a (.inl rfl), ← hq _ b (.inl rfl)]
  exact c.grid.round_constant hs (fun _ ↦ c.round) q
    (fun _ _ _ hx hv hw ↦ c.rounding hf q he hx hv hw)
    (c.wall.here a.property) (c.wall.here b.property)

end Carried

end TopologyByExample.FixedPointIndex.Cubical.Grid
