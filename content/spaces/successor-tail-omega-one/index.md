---
name: Successor-tail topology on the first uncountable ordinal
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OmegaOneEventualSuccessors.Space
  module: TopologyByExample.Spaces.SuccessorTails.Profile
forms:
  subject: the successor-tail topology on the first uncountable ordinal
---
## Definition

On the set of [countable ordinals](../omega-one/index.md), keep the empty set
and those order-open sets which contain every successor ordinal above some
countable ordinal. Write $S$ for the set of successors and $X$ for this space.

## Description

Any two nonempty open sets meet in a tail of $S$. Even a countable
intersection of nonempty open sets [contains such a tail](almost-p-space.md).
Yet $X$ has [the same compact sets as the order topology](results/compact-traces.md),
and the two topologies agree on each of them. It also has
[the same continuous maps from compactly generated spaces](results/compact-tests.md).

The distinction is visible on countably compact sets. The whole space is
[ω-bounded](omega-bounded.md) and every compact subset of its square
[is closed](kc-square.md),
but removing one successor leaves a
[countably compact set that is not closed](strongly-kc.md).
See also the [countable power](../successor-tail-omega-one-power/index.md).
