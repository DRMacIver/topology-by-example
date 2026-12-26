/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Resolved.CpSignalSites
import TopologyByExample.OpenProblems.Resolved.CpSignalsOpen
import TopologyByExample.OpenProblems.Resolved.CpSignalCone

/-!
# Countable subsets are closed under projective completeness

A countable nonclosed set would yield an open continuous map onto a
second-countable space which is not Čech complete.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.CpSignals

/-- After the countable closed subspaces have been shown discrete, any
remaining countable nonclosed set contradicts projective completeness. -/
public theorem closed {X : Type} [TopologicalSpace X] [T35Space X]
    (h : ∀ D : Set X, D.Countable → IsClosed D → IsDiscrete D)
    (hp : TkachukCpOpenProblems.IsProjectivelyComplete (CpSpace X))
    (A : Set X) (hc : A.Countable) : IsClosed A := by
  by_contra hn
  obtain ⟨d⟩ := sites X h A hc hn
  obtain ⟨T, ht, ho, hs⟩ := d.onto
  exact incomplete d.z d.acc (hp _ T inferInstance inferInstance ht ho hs)

end TopologyByExample.OpenProblems.Resolved.CpSignals
