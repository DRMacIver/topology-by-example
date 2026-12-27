/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.Theorems.Banach.Homeomorphisms.CubeSimple

/-!
# The normal subgroup question for the Hilbert cube

The product decomposition and commutator argument proves topological
simplicity for precisely the compact-open topology of TBE-OP-0837.

Deklan Webster gave the first proof here, in `Resolved/SimpleHomeo.lean`. This is an
alternative argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set
open TopologyByExample.Banach TopologyByExample.Banach.HomeomorphismGroup
open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Resolved.HilbertCubeGroup

/-- TBE-OP-0837. The homeomorphism group of the Hilbert cube is topologically simple. -/
theorem op0837 : GlasnerMegrelishviliHomeoHilbertCubeTopologicallySimple := by
  intro S hc h1 hm hi hn he
  obtain ⟨h, hh, hne⟩ := he
  let N : Subgroup (Cube ≃ₜ Cube) :=
    { carrier := S
      one_mem' := h1
      mul_mem' := fun ha hb ↦ hm _ hb _ ha
      inv_mem' := fun ha ↦ hi _ ha }
  have : N.Normal := ⟨fun a ha g ↦ hn g a ha⟩
  exact congrArg (fun M : Subgroup (Cube ≃ₜ Cube) ↦ (M : Set (Cube ≃ₜ Cube)))
    (eq_top_of_closed_normal (N := N) hc hh hne)

end TopologyByExample.OpenProblems.Resolved.HilbertCubeGroup
