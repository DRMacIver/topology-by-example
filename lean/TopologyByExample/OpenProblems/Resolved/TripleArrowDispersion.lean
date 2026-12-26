/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.Spaces.TripleArrow.Dispersion
import TopologyByExample.Theorems.ConnectednessExtremes

/-!
# Local compactness with a dispersion point and an unbounded function

The triple arrow construction gives a locally compact space with a
dispersion point and an unbounded continuous real function. A dispersion
point implies biconnectedness, and the function also rules out strong
connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined

/-- A locally compact nonpseudocompact space with a dispersion point. -/
public theorem op8266 : Curated100Frontier8266 :=
  ⟨TripleArrowDispersion, inferInstance, inferInstance, inferInstance,
    TripleArrowDispersion.not_pseudocompact⟩

/-- A biconnected locally compact space need not be strongly connected. -/
public theorem op8945 : Curated100Frontier8945 := by
  obtain ⟨X, t, _, hl, hn⟩ := op8266
  exact ⟨X, t, inferInstance, hl, fun _ ↦ hn inferInstance⟩

/-- A biconnected locally compact space need not be pseudocompact. -/
public theorem op8961 : Curated100Frontier8961 := by
  obtain ⟨X, t, _, hl, hn⟩ := op8266
  exact ⟨X, t, inferInstance, hl, hn⟩

/-- Local compactness and a dispersion point do not imply strong connectedness. -/
public theorem op9190 : Curated100Frontier9190 := by
  obtain ⟨X, t, hd, hl, hn⟩ := op8266
  exact ⟨X, t, hd, hl, fun _ ↦ hn inferInstance⟩

end TopologyByExample.OpenProblems.Resolved
