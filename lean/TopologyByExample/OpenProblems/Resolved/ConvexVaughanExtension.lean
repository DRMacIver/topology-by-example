/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.ConvexVaughanExtension

/-!
# A convex space containing Vaughan's space as a closed subspace

The convex extension of Vaughan's space is the union of compact sets indexed by the countable
ordinals. These compact sets contain the closures of countable subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.ConvexVaughanExtension

/-- The convex extension of Vaughan's space is first countable and sequentially compact.
The closed copy prevents normality and hence also separability by ω-boundedness. -/
public theorem op11671 : FrontierMined.GeneralObstructionRowMUA11671 :=
  have := TopologyByExample.ConvexVaughanExtension.locallyPathConnectedSpace
  ⟨TopologyByExample.ConvexVaughanExtension, inferInstance, inferInstance,
    TopologyByExample.ConvexVaughanExtension.not_normalSpace, inferInstance, inferInstance,
    TopologyByExample.ConvexVaughanExtension.not_separableSpace, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.ConvexVaughanExtension
