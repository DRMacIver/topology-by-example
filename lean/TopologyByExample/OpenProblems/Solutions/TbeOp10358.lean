/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.CoarseCantorSequenceProduct

/-!
# A sequentially compact, totally disconnected space that is not Baire (TBE-OP-10358)

The product of the Cantor space with a convergent sequence, with a coarser topology
(`TopologyByExample.CoarseCantorSequenceProduct`), is sequentially compact and totally
disconnected, and not a Baire space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10358

/-- `TBE-OP-10358` has a positive answer. -/
theorem curated100Frontier10358 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10358 :=
  ⟨CoarseCantorSequenceProduct, inferInstance, inferInstance, inferInstance,
    CoarseCantorSequenceProduct.not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10358
