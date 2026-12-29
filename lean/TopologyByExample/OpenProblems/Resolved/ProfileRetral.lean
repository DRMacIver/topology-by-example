/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# The countable Mal'tsev retral question

A continuous section of a retraction is an embedding. Its image is
the fixed-point set of the resulting continuous idempotent and is
therefore closed in a Hausdorff group.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.RetralSection


/-- TBE-OP-4184 and TBE-OP-2841 agree. The condition that the section
be a closed embedding follows from the retraction identity. -/
public theorem op4184 : RecentProgress2.ArhangelskiiCountableMaltsevIsRetral ↔
    Opit2Ch57To70.MoscowCountableMaltsevSpaceIsRetral := by
  constructor
  · intro h X t hx hc ht hm
    obtain ⟨_,G,m,s,i,r,hG,h₂,hi,hr,hri⟩ := h X hx hc ht hm
    exact ⟨G,m,s,hG,h₂,i,r,hi.continuous,hr,hri⟩
  intro h X t hx hc ht hm
  obtain ⟨G,m,s,hG,h₂,i,r,hi,hr,hri⟩ := h X hx hc ht hm
  exact ⟨ht,G,m,s,i,r,hG,h₂,LeftInverse.isClosedEmbedding hri hr hi,hr,hri⟩

assert_standard_axioms op4184

end TopologyByExample.OpenProblems.Resolved.RetralSection
