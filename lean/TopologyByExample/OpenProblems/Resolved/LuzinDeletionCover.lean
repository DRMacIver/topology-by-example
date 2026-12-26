/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import all TopologyByExample.ForbiddenTriples.Games
import TopologyByExample.Spaces.CondensedLuzinDeletion
import TopologyByExample.Theorems.CountableClosed
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.PointFiniteDeletion

/-!
# Countable deletions from a Luzin set

The condensed Luzin set with countable deletions is ω-Rothberger under CH.
Its compact subsets are finite since all countable subsets are closed,
so it is also k-Rothberger. Its coarser separable metric topology gives
a Gδ diagonal and obstructs metacompactness via the Baire property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined

/-- Under CH, a k-Rothberger space with a Gδ diagonal need not be metacompact. -/
public theorem op11416_of_ch (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    RankedTriple0665 := by
  have := CondensedLuzinDeletion.nonempty ch
  have := CondensedLuzinDeletion.baireSpace ch
  have := CondensedLuzinDeletion.countableSetsClosed
  have ha := CountableClosed.anticompact CondensedLuzinDeletion.countableSetsClosed.out
  exact ⟨CondensedLuzinDeletion, inferInstance,
    gdeltaDiagonal_of_injective CondensedLuzinDeletion.continuous_forget
      CondensedLuzinDeletion.injective_forget isClosed_diagonal.isGδ,
    (ForbiddenTriples.anticompact_games _ ha _ _).mp
      (CondensedLuzinDeletion.omegaRothberger ch),
    not_metacompact_of_countable_deletions CondensedLuzinDeletion.not_hasIsolatedPoint
      CondensedLuzinDeletion.continuous_forget CondensedLuzinDeletion.injective_forget
      CondensedLuzinDeletion.surjective_forget
      (fun _ ho _ hx ↦ CondensedLuzinDeletion.exists_open ho hx)⟩

end TopologyByExample.OpenProblems.Resolved
