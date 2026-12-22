/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.SparseTwin027

/-!
# A biconnected space that is not `T₀` is hyperconnected

Any two nonempty open sets in such a space meet
(`TopologyByExample.BiconnectedNonT0.inter_nonempty`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster. The statement about `PreirreducibleSpace` was added by an AI system working under
the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.BiconnectedNonT0

variable {X : Type*} [TopologicalSpace X]

/-- A biconnected space that is not `T₀` is hyperconnected (`PreirreducibleSpace`). -/
theorem preirreducibleSpace [BiconnectedSpace X] (h : ¬T0Space X) :
    PreirreducibleSpace X where
  isPreirreducible_univ U V hU hV hUn hVn := by
    obtain ⟨z, hzU, hzV⟩ := inter_nonempty h hU hV (hUn.mono inter_subset_right)
      (hVn.mono inter_subset_right)
    exact ⟨z, trivial, hzU, hzV⟩

end TopologyByExample.BiconnectedNonT0
