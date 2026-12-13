/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
import TopologyByExample.Spaces.RealLayeredSpace

/-!
# Solution wrapper for `RealLayeredSpace`

The space construction and property proofs live in `TopologyByExample.Spaces.RealLayeredSpace`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.RealLayeredSpace

open TopologyByExample.Spaces.RealLayeredSpace in
/-- The full homeomorphism group acts sharply transitively and is uncountable. -/
theorem proved : FrontierMined.HomeoGroupsFrontierUncountableUniquelyHomogeneous :=
  ⟨X, inferInstance, not_countableHomeomorphismGroup, unique⟩

end TopologyByExample.OpenProblems.Solutions.RealLayeredSpace
