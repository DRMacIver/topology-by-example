/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.LinePositive
import TopologyByExample.Spaces.PeriodicMotion.Line.Chart
import TopologyByExample.Spaces.PeriodicMotion.Line.Color

/-!
# A projective realization with discontinuous compact-open operations

Use the affine chart on which the shears at coordinate zero act by translation.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set
open TopologyByExample.ContactRigid
open TopologyByExample.TorsionAction
open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.Motion.Line

open TopologyByExample.PeriodicMotion TopologyByExample.PeriodicMotion.Line

/-- TBE-OP-6298. The projective realization with no compact-open group. -/
public theorem op6298 : HomeomorphismProfile00001011101110001101000 := by
  have : Countable F := countable_field
  obtain ⟨c, hp, -⟩ := Line.patterns_exists F
  have r := Line.rich hp
  obtain ⟨t, ht, hconn, hc, he, hm, _, _, _, hf⟩ :=
    decorated_rich r (separates two r) (of_two two) (pt F) ∅ (by simp) (by simp)
  obtain ⟨htwo, htor, hnc, hnm, hcnt, hslh, hcdh, _⟩ :=
    properties (Line.uncountable F) (Line.faithful r) two hm period hc he
  exact ⟨P F, t, htwo, htor, hnc, ht, hconn, hnm, hcnt,
    bad hc (hf rfl) hm, hfpp he, hslh, hcdh⟩

end TopologyByExample.OpenProblems.Resolved.Motion.Line
