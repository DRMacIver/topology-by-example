---
name: "A compact dense set from finitely many sequences"
kind: implication
hypotheses: [countably-many-regular-open-sets, countable-pi-weight]
conclusion: compact-bounded
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.compactBounded
---
## Statement

Every space with [countably many regular open sets](../properties/countably-many-regular-open-sets.md)
and [countable $\pi$-weight](../properties/countable-pi-weight.md)
is [compact-bounded](../properties/compact-bounded.md).

## Proof

In each irreducible component choose a [sequence converging to every
point of the component](finite-cellularity-component-sequences.md).
Its range is compact, since the sequence converges to its first term.
The union of these finitely many compact sets is compact and dense,
so it meets every member of any sequence of nonempty open sets. $\blacksquare$
