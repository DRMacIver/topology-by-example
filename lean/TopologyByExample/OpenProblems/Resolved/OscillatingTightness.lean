/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.Spaces.OscillatingProfile
import TopologyByExample.Theorems.Separation

/-!
# A separable hereditarily Lindelöf space without countable tightness

The Arens–Fort extension of the oscillating pairs is a zero-dimensional
Hausdorff space. It is hereditarily Lindelöf, hence perfectly normal, and
its countably many isolated points are dense. It contains an uncountable
Lindelöf weak P-space as a closed subspace, so its tightness is uncountable.

This file was written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, and applies a construction written by Codex
(OpenAI's AI model) under the same direction.
-/

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.OscillatingTightness

open FrontierMined OscillatingPairs

/-- TBE-OP-8958. The extension is perfectly normal and separable. -/
public theorem op8958 : Curated100Frontier8958 := by
  have : HereditarilyLindelofSpace Extension := Extension.hereditarilyLindelof
  have : ZeroDimensionalSpace Extension := Extension.zeroDimensional
  obtain ⟨i, -, hc, hd, -⟩ := extension_structure
  exact ⟨Extension, inferInstance,
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace,
    ⟨_, hc, hd⟩, Extension.not_countablyTight⟩

/-- TBE-OP-9538. The extension is hereditarily Lindelöf with a clopen basis. -/
public theorem op9538 : Curated100Frontier9538 :=
  ⟨Extension, inferInstance, Extension.hereditarilyLindelof, Extension.zeroDimensional,
    Extension.not_countablyTight⟩

end TopologyByExample.OpenProblems.Resolved.OscillatingTightness
