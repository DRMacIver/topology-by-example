/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArensBridgeTrees
public import TopologyByExample.Spaces.KatetovSubspace

/-!
# The Arens bridge tree over Katětov's subspace of `βℕ`

## Main definitions

* `TopologyByExample.ArensTree.KatetovTree`: the space.

## Main results

* `TopologyByExample.ArensTree.KatetovTree.biconnectedSpace`: the space is biconnected.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.ArensTree

/-- The Arens bridge tree over Katětov's subspace of `βℕ`. -/
abbrev KatetovTree : Type := Tree (KatetovSubspace (Filter.hyperfilter ℕ))

/-- The Arens bridge tree over Katětov's subspace is biconnected. -/
theorem KatetovTree.biconnectedSpace : BiconnectedSpace KatetovTree :=
  (tree_dispersion _).2.1 inferInstance

end TopologyByExample.ArensTree
