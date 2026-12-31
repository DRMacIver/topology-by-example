/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Primitive
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Splitting a closed wall along the seam

A normalised potential yields a colouring which is locally constant
off the seam and agrees with the prescribed side near the seam. The
two closed colour classes, both including the seam, give the halves.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Seam

open Metric Set Filter Grid
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {h : ℝ} {S T C V : Set X} {i j k : Axis}
  {v w u : Vertices π T h} {s : Steps (Vertices π T h)}

omit [MetricSpace X] in
theorem bit_eq (V : Set X) (x : X) : bit V x = 1 ↔ x ∈ V := by
  by_cases hx : x ∈ V <;> simp [bit, hx]

theorem tag_near (e : Seam π S C V h) (g : Grid π T h) (hx : x ∈ S) (hn : x ∉ C)
    (hv : dist v.val x < h) : ∀ᶠ y in 𝓝 x, tag C V y v.val = tag C V x v.val := by
  by_cases he : v.val ∈ C
  · have hd : x ∈ ball v.val (4 * h) := mem_ball.mpr (by rw [dist_comm]; linarith [g.pos])
    filter_upwards [e.stable _ he _ hd hx hn] with y hy
    simp only [tag, he, ↓reduceIte]
    exact Steps.bit_eq ((bit_eq ..).trans (hy.trans (bit_eq ..).symm))
  exact Eventually.of_forall fun _ ↦ by simp only [tag, he, ↓reduceIte]

theorem split (e : Seam π S C V h) (c : Carried π T h S) (hf : c.grid.mesh.Fits s)
    (hs : IsConnected S) (hc : IsConnected C) (hv : C ⊆ V)
    (ht : s.Simple (Layout.marks (figures π T h S))) :
    ∃ A B, Split S C A B ∧ Beside S C V A ∧ Beside S C (C ∪ Vᶜ) B := by
  obtain ⟨p, hp, hz⟩ := e.primitive c hf hc ht
  obtain ⟨q, hq⟩ := e.assign c hf hp
  have hnear {x : X} {v : Vertices π T h} (hu : dist v.val x < h) :
      ∀ᶠ y in 𝓝 x, dist v.val y < h :=
    (continuous_const.dist continuous_id).continuousAt.eventually (gt_mem_nhds hu)
  refine halves c.wall.compact hs (c.wall.compact.of_isClosed_subset e.closed e.subset)
    hc e.subset hv q (fun x hx hn ↦ ?_) (fun x hx ↦ ?_)
  · obtain ⟨v, hr⟩ := c.round hx
    filter_upwards [hnear hr, e.tag_near c.grid hx hn hr] with y hy he hs'
    rw [hq x hx v hr, hq y hs' v hy, he]
  obtain ⟨v, hr⟩ := c.round (e.subset hx)
  have hh := e.rounded c.grid hx hr
  filter_upwards [hnear hr] with y hy hs'
  rw [hq y hs' v hy, hz _ hh, zero_add]
  simp only [tag, hh, ↓reduceIte, bit_eq]

assert_standard_axioms split

end TopologyByExample.FixedPointIndex.Cubical.Seam
