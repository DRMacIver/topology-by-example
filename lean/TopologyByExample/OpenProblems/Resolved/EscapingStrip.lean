/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.Spaces.EscapingStrip

/-!
# A core-compact k-Rothberger space without a countable cofinal family of compact sets

Every compact subset of the descending strip meets only countably many
fibres, so even a countable cover by compact sets is impossible.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.EscapingStrip

open FrontierMined OrdinalCombinatorics Escaping

/-- TBE-OP-11298. Under diamond the descending strip is core-compact
and k-Rothberger but fails to be hemicompact. -/
theorem triple178 (h : Diamond) : RankedTriple0178 := by
  let b := auxiliary h
  refine ⟨b.Strip, inferInstance, b.core, ?_, b.kRothberger⟩
  intro hh
  obtain ⟨K, hk, hc⟩ := hh.out
  obtain ⟨a, ha⟩ := exists_bound_of_countable
    (countable_iUnion fun n ↦ b.countable_projection (hk n))
  obtain ⟨p, hp, _⟩ := b.between a le_rfl le_rfl zero_lt_one
  obtain ⟨n, hn⟩ := hc _ (isCompact_singleton (x := p))
  exact lt_irrefl a (ha (mem_iUnion.2 ⟨n, p, hn (mem_singleton p), hp⟩))

end TopologyByExample.OpenProblems.Resolved.EscapingStrip
