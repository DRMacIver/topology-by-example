/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Spaces.FiniteSupportPaths

/-!
# An ultraconnected space with two inequivalent paths

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6655

open FrontierMined FiniteSupportExtension

/-- TBE-OP-6655. The finite support extension of the real line contains a compact interval
and admits two paths with common endpoints that are not homotopic relative to the endpoints. -/
theorem op6655 : Curated100Frontier6655 :=
  ⟨FiniteSupportExtension ℝ, inferInstance, inferInstance, not_anticompact_real,
    not_simplyConnected_real⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6655
