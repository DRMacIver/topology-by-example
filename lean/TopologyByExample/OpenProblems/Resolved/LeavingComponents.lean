/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Connected.Clopen
import TopologyByExample.Theorems.BoundaryBumping

/-!
# Components which leave an open set

Let `L` be a closed connected set in a compact Hausdorff space, and let `O` be an open set which
does not contain `L`. Then the components of `L ∩ cl O` which meet `O` are not contained in `O`.
This is a form of the boundary bumping theorem.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. The proof was refactored by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.LeavingComponents

/-- A component of the trace of a continuum on the closure of an open set leaves the open set. -/
public theorem exists_leaving {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {L O : Set X} (hL : IsClosed L) (hLc : IsPreconnected L) (hO : IsOpen O) (hLO : ¬ L ⊆ O)
    {d : X} (hd : d ∈ L ∩ O) : ∃ C : Set X, C ⊆ L ∩ closure O ∧ IsCompact C ∧ IsPreconnected C ∧
      d ∈ C ∧ ¬ C ⊆ O := by
  obtain ⟨C, hC, hCc, hconn, hdC, hne⟩ :=
    hLc.exists_compact_connected_sdiff hL.isCompact hO hLO hd
  exact ⟨C, hC.trans (inter_comm _ _).subset, hCc, hconn.isPreconnected, hdC,
    sdiff_nonempty.mp hne⟩

end TopologyByExample.OpenProblems.Resolved.LeavingComponents
