/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteRays.Classification
public import TopologyByExample.OpenProblems.Opit2Ch18To37

/-!
# Charatonik's conjecture on isolated dendrites

Apply the monotone classification, identifying ramification by three
arcs with the existence of three distinct directions at a point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions

open Opit2Ch18To37 DendriteC2 DendriteIsolation

/-- TBE-OP-3617. Isolation under monotone surjections is equivalent
to finiteness of the ramification set. -/
theorem charatonikDendriteMonotoneIsolatedIffFiniteRamification :
    CharatonikDendriteMonotoneIsolatedIffFiniteRamification := by
  intro X _ hX
  have := tree_of_dendrite hX
  have he : branches X = {p : X | IsRamificationPoint p} :=
    Set.ext fun p ↦ branch_iff_arms p
  rw [← he]
  exact isolated_iff_finite hX

end TopologyByExample.OpenProblems.Solutions
