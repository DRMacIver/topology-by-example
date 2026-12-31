/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Subfront
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The top boundary components are spheres

Carry the whole boundary and the chosen component on the same mesh.
Restricted exactness gives the extremal Euler count for the component,
while the orientations and face separation come from the chart blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {t : ℝ} {S T : Set X}

variable {ι κ : Type*} {U : ι → Set Pt} {A : Nerve ι} {V : ι → Set X} {i j k : ι}

variable {l m n : Axis} {p q : Bits} {σ : Signs}

variable {P : ι → Block} {R : Block}
  {h : ℝ} {v w u : Vertices π T h} {s : Steps (Vertices π T h)} {d e : Site}

theorem Packed.top_sphere [Finite ι] (r : Packed π U A V P) (hs : A.Splits)
    (hc : Component (frontier (solid π V P)) S) : Sphere π S := by
  have hp := r.sheet
  have ho := r.orthogonal
  have hw := (hc.directed hp ho r.directed).without hp
  have hr := hw.regular (hc.orthogonal hp ho) hp
  obtain ⟨T, ht, hh⟩ := hp.padding r.compact
  have hi := r.compact.isClosed.frontier_subset.trans hh
  obtain ⟨h, hf, h₁, h₂⟩ := ((r.frame ht hh).and ((Grid.carried hp r.regular ht hi).and
    (Grid.carried hp hr ht (hc.subset.trans hi)))).exists
  have := hf.grid.finite
  obtain ⟨s, he⟩ := hf.grid.mesh.exists_fits
  apply r.sphere hc
  apply (h₂.closed he hc.connected hw).2.mpr
  apply (h₁.layout he).restrict (h₂.layout he) _ (hf.simple hs he)
  exact fun v hv ↦ hc.figure hp ho ((hr.model _).here.mpr hv)

assert_standard_axioms Packed.top_sphere

end TopologyByExample.FixedPointIndex.Cubical
