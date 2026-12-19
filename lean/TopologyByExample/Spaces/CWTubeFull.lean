/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeBase

/-!
# The ambient space of pairs of nonempty disjoint sets

Forgetting both face conditions gives an ambient order whose realisation
is a sphere. Its coordinates have maximum one and minimum minus one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.CWTube

/-- All disjoint nonempty pairs in the same order. -/
abbrev Ambient (V : Type) := {p : Set V × Set V //
  p.1.Nonempty ∧ p.2.Nonempty ∧ Disjoint p.1 p.2}

instance {V : Type} [Fintype V] : Fintype (Ambient V) := Fintype.ofFinite _

/-- The ambient polyhedron, specified by the two extreme coordinate values. -/
def FullLevel (V : Type) : Set (V → ℝ) :=
  {x | (∀ i, |x i| ≤ 1) ∧ (∃ i, x i = 1) ∧ (∃ i, x i = -1)}

end TopologyByExample.CWTube
