/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BlockCoherent
public import TopologyByExample.Theorems.LimitSober
import TopologyByExample.Theorems.LocalHomeomorphTransfers

/-!
# Quasi-sobriety of block labellings

A greatest limit of an ultrafilter whose limits form an irreducible closed
set is a generic point of that set. The covering charts transfer the result
from words to orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CompactBlocks

variable {G : Type*} [Finite G]

/-- Every irreducible closed set of block labellings has a generic point. -/
theorem total_quasiSober : QuasiSober (Total G) :=
  quasiSober_of_limit fun _ _ h ↦ greatest_limit h

/-- Open covering charts transfer quasi-sobriety to the space of orbits. -/
theorem quasiSober [Group G] : QuasiSober (Space G) := by
  have : QuasiSober (Total G) := total_quasiSober
  exact quotient_covering.isLocalHomeomorph.quasiSober quotient_covering.surjective

end TopologyByExample.CompactBlocks
