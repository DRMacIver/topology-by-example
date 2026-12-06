/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch27

/-!
# Halbeisen 27.S.stem_nodes_splitting: nodes above the stem of a Laver tree are splitting nodes

This file states the remark from Chapter 27 that, for a Laver tree with stem `s`, every node of the tree that
extends `s` is a splitting node. The tree is a set of strictly increasing finite sequences in the sense of the
glossary (`IsLaverTree`), and the stem is the glossary's `IsLaverStem`. The splitting nodes are the glossary's
`splitNodes` (Chapter 25's `split(T)`), applied to the Chapter 25 tree `hT.1.toTree` that the glossary builds
from the Laver tree. No hypothesis is added and no condition is dropped. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 27.S.stem_nodes_splitting. If `s` is the stem of a Laver tree `T`, then every node `t` of `T`
extending `s` is a splitting node of `T`. -/
theorem splitNodes_of_isLaverStem_initSeg {T : Set (List ℕ)} {s : List ℕ} (hT : IsLaverTree T)
    (hs : IsLaverStem T s) {t : List ℕ} (ht : t ∈ T) (hst : InitSeg s t) :
    t ∈ splitNodes hT.1.toTree := by
  sorry

end Halbeisen
