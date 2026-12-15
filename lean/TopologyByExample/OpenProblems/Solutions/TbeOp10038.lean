/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.TreeOverBeta

/-!
# A sequentially discrete, weakly locally compact space that is not Baire (TBE-OP-10038)

The space `TopologyByExample.TreeOverBeta.X`, a copy of `βZ` below the ultrafilter tree on the
finite lists of naturals, is compact (hence weakly locally compact) and sequentially discrete but
not Baire.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10038

/-- `TBE-OP-10038`: a sequentially discrete, weakly locally compact space that is not Baire. -/
theorem curated100Frontier10038 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10038 :=
  ⟨TreeOverBeta.X, inferInstance, TreeOverBeta.sequentiallyDiscreteSpace, inferInstance,
    TreeOverBeta.notBaireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10038
