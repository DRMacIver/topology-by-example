/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Theorems.SpreadClosures
public import TopologyByExample.Theorems.ClosureCoverCompact
public import TopologyByExample.Theorems.TinyBundle057
public import TopologyByExample.Theorems.Paracompactness

/-!
# Local compact closures under PFA

For a hereditarily separable space, PFA gives a countable selection of
open sets whose closures cover the space. Applied to neighbourhoods with
compact closure, this gives σ-compactness and hence paracompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.SpreadCompactClosures

open TopologicalSpace

open FrontierMined

private theorem paracompact {X : Type} [TopologicalSpace X] [HereditarilySeparableSpace X]
    [LocallyRelativelyCompactSpace X] (h : SetTheory.PFA) : ParacompactSpace X := by
  have : CountableSpread X := countableSpread_of_hereditarilySeparable
  have : SigmaCompactSpace X :=
    (NoS.pfa_almostHereditarilyLindelof h).almostLindelof.sigmaCompact_of_local
  have : StronglyParacompactSpace X := SatJ.stronglyParacompact_of_lindelof_lrc
  exact paracompact_of_strong

/-- The negative consistency direction for TBE-OP-9244. -/
theorem no_nonparacompact (h : SetTheory.PFA) : ¬ Curated100Frontier9244 := by
  rintro ⟨X, t, hs, hc, hn⟩
  exact hn (paracompact h)

/-- The negative consistency direction for TBE-OP-9635. -/
theorem no_countable_failure (h : SetTheory.PFA) : ¬ Curated100Frontier9635 := by
  rintro ⟨X, t, hs, hc, hn⟩
  have := paracompact (X := X) h
  exact hn inferInstance

end TopologyByExample.OpenProblems.Resolved.SpreadCompactClosures
