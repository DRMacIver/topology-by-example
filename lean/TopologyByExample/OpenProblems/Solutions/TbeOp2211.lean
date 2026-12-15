/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.Theorems.EllentuckCountableMetacompactness

/-!
# TBE-OP-2211: The Ellentuck space is not countably metacompact

The proof is `TopologyByExample.Ellentuck.not_countablyMetacompactSpace`; this file applies it to
the catalogue statement and to its equivalent formulation for van Douwen's space `Ω`.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2211

/-- The Ellentuck space fails countable metacompactness. -/
public theorem disproved : ¬ FrontierMined.EllentuckCountableMetacompactness :=
  Ellentuck.not_countablyMetacompactSpace

/-- The equivalent powerset formulation asked by van Douwen and Scott. -/
public theorem omega_disproved : ¬ CountablyMetacompactSpace VanDouwenOmega :=
  VanDouwenOmega.not_countablyMetacompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp2211
