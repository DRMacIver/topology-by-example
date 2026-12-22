/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StageCover
public import TopologyByExample.Theorems.QuotientWeakCover
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.StageContraction

/-!
# Homotopy groups of finite labels on the incidence ray

Compact sets in the covering space are finite. Contracting their inclusions
computes the homotopy groups of the orbit space by lifting spheres and loops.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.StageLabels

variable {G : Type*} [Group G] [Countable G]

/-- Paths in the covering space project to paths between orbits. -/
theorem pathConnected : PathConnectedSpace (Space G) :=
  (homotopy_of_quotient_cover quotient_covering nullhomotopic).1

/-- Every two orbits are joined by a path. -/
theorem path_connected : PathPreconnectedSpace (Space G) := ⟨pathConnected.joined⟩

/-- The covering space has trivial higher homotopy groups, hence so does the quotient. -/
theorem aspherical : AsphericalSpace (Space G) :=
  (homotopy_of_quotient_cover quotient_covering nullhomotopic).2.1

/-- Lifted loops identify the fundamental group with the group of label translations. -/
theorem fundamentalGroup (x : Space G) : Nonempty (FundamentalGroup (Space G) x ≃* G) :=
  (homotopy_of_quotient_cover quotient_covering nullhomotopic).2.2 x

end TopologyByExample.StageLabels
