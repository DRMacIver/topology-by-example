/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.BridgeSlide
public import TopologyByExample.Theorems.FixedPointCubical.FaceSlide
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Clearing the one-skeleton of a cubical wall

If two fixed vertices are already joined by clear edges, one can
clear the entire one-skeleton using a supported ambient slide with
finitely many affine formulas.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Steps
open scoped Topology

variable {S O U V B : Set Pt} {a b x y : Pt} {h r t u : ℝ} {i j k : Axis}

namespace Tiling

variable (A : Tiling S h) {C D : Set A.E} {e d : A.E} {p q : A.N}

/-- Clear the mesh without moving the anchors. -/
theorem clear_graph (ho : A.Room O p q) (hb : IsCompact B) (hn : A.pt p ∉ B)
    (hc : A.Clear B C) (he : Agree C p.val q.val) :
    ∃ g : Pt ≃ₜ Pt, Slide O S g ∧ Disjoint (g '' B) (A.graph univ) := by
  have := A.finite
  have h₀ : A.Possible O B C := by
    refine ⟨Homeomorph.refl _, .refl _ _, ?_⟩
    simpa using hc
  obtain ⟨g, hg, hf⟩ := clear_all A.genuine A.paired A.simple A.joined (A.Possible O B) p q
    ⟨C, h₀, he⟩ (fun _ hh hx _ hy ↦ A.clear_bridge ho hb hn hh hx hy)
    (fun _ hh _ _ hn' hi hd ↦ A.clear_face ho hb hh hn' hi hd)
  refine ⟨g, hg, disjoint_left.mpr fun x hx h ↦ ?_⟩
  obtain ⟨e, he, hu⟩ := mem_iUnion₂.mp h
  exact hf _ he hu hx

assert_standard_axioms clear_graph

end Tiling

end TopologyByExample.FixedPointIndex.Cubical
