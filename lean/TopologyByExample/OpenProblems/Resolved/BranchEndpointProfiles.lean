/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.BranchEndpoints
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Three profiles witnessed by one tree with many endpoints

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

namespace TopologyByExample.OpenProblems.Resolved.BranchEndpointProfiles

open FrontierMined

/-- TBE-OP-11201. The set of endpoints contains an uncountable closed discrete subspace. -/
public theorem op11201 : Curated100Frontier11201 := by
  obtain ⟨X, t, ha, hd, _, hl, _⟩ := BranchEndpoints.witness
  exact ⟨X, t, ha, hd, hl⟩

/-- TBE-OP-11205. The discrete subspace already has weight greater than the continuum. -/
public theorem op11205 : Curated100Frontier11205 := by
  obtain ⟨X, t, ha, hd, _, _, hw, _⟩ := BranchEndpoints.witness
  exact ⟨X, t, ha, hd, hw⟩

/-- TBE-OP-11209. The Cantor cube of endpoints contains a copy of βℕ. -/
public theorem op11209 : Curated100Frontier11209 := by
  obtain ⟨X, t, ha, hd, hb, _⟩ := BranchEndpoints.witness
  exact ⟨X, t, ha, hb, hd⟩

assert_standard_axioms op11201
assert_standard_axioms op11205
assert_standard_axioms op11209

end TopologyByExample.OpenProblems.Resolved.BranchEndpointProfiles
