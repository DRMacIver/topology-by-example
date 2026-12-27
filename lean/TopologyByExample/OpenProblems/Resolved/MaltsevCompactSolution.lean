/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.Theorems.MaltsevCompact.Nonretraction

/-!
# Arhangel'skii's compact Mal'tsev space problem

For the negative answer see R. Cauty, *Espaces de Maltsev compacts qui
ne sont pas des rétractes de groupes compacts*, Bull. Polish Acad. Sci.
Math. 46 (1998), 67–70, reviewed in Zbl 0893.22002. Here the example is
the orbit space of a procyclic action on a countable power of the unit
quaternions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.RecentProgress2

open MaltsevCompact

/-- Arhangel'skii Problem 4.4, TBE-OP-1168. -/
theorem not_compactMaltsevRetractOfCompactGroup :
    ¬ ArhangelskiiCompactMaltsevRetractOfCompactGroup := by
  intro h
  obtain ⟨G, g, t, e, r, tg, hc, ht, he, hr, hre⟩ :=
    h (Orbit 7) inferInstance (compact_orbit 7) (hausdorff_orbit 7) (maltsev_orbit (by decide))
  exact not_retract_orbit he.continuous hr hre

end TopologyByExample.OpenProblems.RecentProgress2
