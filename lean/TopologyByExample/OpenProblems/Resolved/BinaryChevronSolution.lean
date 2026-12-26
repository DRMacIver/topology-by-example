/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.BinaryChevronBranches
public import TopologyByExample.Spaces.BinaryChevronCompact

/-!
# A totally disconnected sequentially compact space containing βℕ

The finite-coordinate coarsening of the chevron topology leaves the product
topology on the top level, allowing the ultrafilter space to embed there.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions

/-- TBE-OP-10742, witnessed on the binary tree of height the initial ordinal
of the continuum plus one. -/
theorem binaryChevron10742 : FrontierMined.Curated100Frontier10742 :=
  ⟨BinaryChevron.Tree BinaryChevron.Index false, inferInstance,
    BinaryChevron.index_containsBetaNat, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions
