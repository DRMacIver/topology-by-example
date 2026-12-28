/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecDeletion
public import TopologyByExample.Spaces.GroupableLuzin.Refinement
public import TopologyByExample.Spaces.SumLuzin
public import TopologyByExample.Spaces.CondensedLuzinDeletion
import all TopologyByExample.Spaces.LeafBundle022

/-!
# Countable deletions on Luzin sets

The deletion refinements of four Luzin sets used in covering
selection problems are nodec.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal (continuum aleph)

namespace TopologyByExample

variable (hCH : continuum.{0} = aleph 1)
include hCH

/-- The countable-deletion refinement of the generic Luzin set is nodec. -/
theorem LuzinDeletion.nodec : NodecSpace LuzinDeletion.Space :=
  CountableDeletion.nodec_of_bijection
    (fun _ h ↦ (GenericLuzinSpace.isLuzinSet hCH).countable_of_isMeagre h.isMeagre)
    LuzinDeletion.closed LuzinDeletion.continuous_forget
    ⟨fun _ _ h ↦ h, fun x ↦ ⟨x, rfl⟩⟩ fun _ hu x hx ↦ hu x hx

/-- The condensed subspace of the refined generic Luzin set is nodec. -/
theorem CondensedLuzinDeletion.nodec : NodecSpace CondensedLuzinDeletion :=
  (LuzinDeletion.nodec hCH).of_isEmbedding .subtypeVal

/-- The deletion refinement of the Luzin set with prescribed sums is nodec. -/
theorem SumLuzinDeletion.nodec : NodecSpace SumLuzinDeletion :=
  CountableDeletion.nodec fun _ h ↦ (SumLuzinSpace.isLuzinSet hCH).countable_of_isMeagre
    h.isMeagre

/-- The deletion refinement of the Luzin set with groupable subcovers is nodec. -/
theorem GroupableLuzinDeletion.nodec : NodecSpace GroupableLuzinDeletion :=
  CountableDeletion.nodec fun _ h ↦ (GroupableLuzinSpace.isLuzinSet hCH).countable_of_isMeagre
    h.isMeagre

end TopologyByExample
