/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SmallDowkerGroup
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.Theorems.CollectionwiseNormal

/-!
# A topological group of size less than the continuum which is not fully T₄

The group of `SmallDowkerGroup` is not normal, so it is not fully T₄ either.
As there, the hypothesis is the statement certified by
`Forcing.twoGapsConsistentWithZFC`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined

/-- **TBE-OP-9362**, existence side: if 𝔠 = ℵ₇ and ℵ_ω ≤ 2^𝔠, there is a topological group of
size less than 𝔠 which is not fully T₄. -/
public theorem op9362_of_two_gaps
    (h : continuum.{0} = aleph 7 ∧ aleph.{0} Ordinal.omega0 ≤ 2 ^ continuum.{0}) :
    Curated100Frontier9362 := by
  obtain ⟨G, t, hg, hc, hn⟩ := op9510_of_two_gaps h
  exact ⟨G, t, hg, hc, fun _ ↦ hn inferInstance⟩

end TopologyByExample.OpenProblems.Resolved
