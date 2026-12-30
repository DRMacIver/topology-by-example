/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ClopenRefinementProperties
public import TopologyByExample.Theorems.FiniteSupportCovers
public import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Open refinements on the clopen refinement of finite supports

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ClopenRefinement

variable {A : Type} [Infinite A]

omit [Infinite A] in
private theorem support_injective : Function.Injective (Point.support (A := A)) :=
  fun _ _ h ↦ Point.ext h

private theorem support_open (m : Mark A) : IsOpen {x : Point A | m ∈ x.support} := by
  simpa only [initial_true] using test_open A m true

/-- Positive membership tests already witness hereditary metacompactness. -/
theorem every_subspace_metacompact (T : Set (Point A)) : MetacompactSpace T :=
  hereditarily_metacompact_of_finite_supports Point.support support_injective support_open T

theorem metacompact : MetacompactSpace (Point A) :=
  metacompact_of_finite_supports Point.support support_injective support_open

end TopologyByExample.ClopenRefinement
