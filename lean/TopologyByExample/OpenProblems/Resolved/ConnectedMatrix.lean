/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Spaces.MatrixConnected
import TopologyByExample.Theorems.CountableClosed
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.Separation

/-!
# Connected anticompact spaces under CH

The interval-valued matrix adapts Deklan Webster's construction for
TBE-OP-2585. Countable subsets are closed, so compact subsets and
convergent sequences have finite range. Regularity and hereditary
Lindelöfness give both perfect normality and hereditary paracompactness.
No countable deletion leaves a totally disconnected complement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined

/-- Under CH a perfectly normal sequentially discrete space need not be
totally disconnected. -/
public theorem op8268 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : Curated100Frontier8268 := by
  obtain ⟨X, t, hr, ht, hl, hc, -, hd⟩ := ConnectedRows.exists_space ch
  exact ⟨X, t, perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace,
    CountableClosed.sequentiallyDiscrete hc.out, fun _ ↦ hd inferInstance⟩

/-- Under CH there is a fully normal anticompact space with no
countable dispersion set. -/
public theorem op8942 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : Curated100Frontier8942 := by
  obtain ⟨X, t, hr, ht, hl, hc, -, hd⟩ := ConnectedRows.exists_space ch
  have : ParacompactSpace X := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact ⟨X, t, CountableClosed.anticompact hc.out,
    ⟨fullyT4Space_of_normalSpace_of_paracompactSpace, ht⟩, hd⟩

/-- Under CH a hereditarily paracompact sequentially discrete space need
not be totally disconnected. -/
public theorem op10095 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : Curated100Frontier10095 := by
  obtain ⟨X, t, hr, ht, hl, hc, -, hd⟩ := ConnectedRows.exists_space ch
  exact ⟨X, t, ⟨fun _ ↦ paracompactSpace_of_regularSpace_of_lindelofSpace⟩,
    CountableClosed.sequentiallyDiscrete hc.out, fun _ ↦ hd inferInstance⟩

end TopologyByExample.OpenProblems.Resolved
