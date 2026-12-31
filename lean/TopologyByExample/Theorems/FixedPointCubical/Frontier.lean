/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Packed

/-!
# Reading the frontier of a closed solid from its octants

A point is interior to a solid model exactly when every full octant is
present. Restriction of models gives the same test at nearby points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {ι κ : Type*} {U : ι → Set Pt} {A : Nerve ι} {V : ι → Set X} {i j k : ι}

variable {l m n : Axis} {p q : Bits} {σ : Signs}

variable {P : ι → Block} {R : Block}

theorem Model.inside_iff {f : Mask} (h : Model π S x f.meets) (hp : Sheet π) :
    x ∈ _root_.interior S ↔ ∀ b, f b := by
  rw [mem_interior_iff_mem_nhds]
  constructor
  · intro hx b
    have he := h.unique hp (Model.interior π hx)
    exact Mask.meets_full.mp (show f.meets (full b) from he.symm ▸ trivial)
  intro hf
  filter_upwards [h] with y hy
  exact hy.mpr ⟨_, part_fill _ (fun _ ↦ true), hf _⟩

theorem Model.boundary_iff {f : Mask} (h : Model π S x f.meets) (hp : Sheet π)
    (hs : IsClosed S) : x ∈ frontier S ↔ f.wall center := by
  rw [frontier, hs.closure_eq, Set.mem_sdiff, h.inside_iff hp, h.here, Mask.wall]
  refine and_congr Iff.rfl ?_
  push Not
  exact ⟨fun ⟨b, hb⟩ ↦ ⟨b, center_part _, hb⟩, fun ⟨b, _, hb⟩ ↦ ⟨b, hb⟩⟩

theorem Model.boundary {f : Mask} (h : Model π S x f.meets) (hp : Sheet π)
    (hs : IsClosed S) (hf : f.Inc p) : Model π (frontier S) x f.wall := by
  filter_upwards [h.restrict hp] with y hy
  have he : Model π S y (f.slice (dir (π x) (π y))).meets := by
    filter_upwards [hy] with z hz
    exact hz.trans hf.slice_meets.symm
  exact (he.boundary_iff hp hs).trans (hf.slice_wall.trans (by rw [refine_center]))

end TopologyByExample.FixedPointIndex.Cubical
