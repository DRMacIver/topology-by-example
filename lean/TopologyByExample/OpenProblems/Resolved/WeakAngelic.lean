/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.Banach.Reflexivity.WeakCluster

/-!
# Angelicity of weak topologies

The relative countable compactness criterion and the sequence description
of weak closure together give the two clauses of angelicity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample.Banach

namespace TopologyByExample.OpenProblems.Resolved.WeakBanachPowers

/-- Every real normed space is angelic in its weak topology. -/
theorem isAngelicSpace_weak (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] :
    IsAngelicSpace (WeakSpace ℝ E) := by
  intro s hs
  have hc := isCompact_weak_closure_iff_forall_cluster.mpr hs
  exact ⟨hc, fun _ hx ↦ (mem_weak_closure_iff_seq_limit hc).mp hx⟩

end TopologyByExample.OpenProblems.Resolved.WeakBanachPowers
