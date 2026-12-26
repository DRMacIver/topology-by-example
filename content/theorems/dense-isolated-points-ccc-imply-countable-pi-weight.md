---
name: 'Countable $\pi$-weight from dense isolated points and the countable chain condition'
kind: implication
hypotheses: [dense-isolated-points, countable-chain-condition]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.Cardinals.countablePiWeight_of_denseIsolated
---
## Statement

A space with [dense isolated points](../properties/dense-isolated-points.md)
and the [countable chain condition](../properties/countable-chain-condition.md)
has [countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

The open singletons are pairwise disjoint and therefore countable in
number. Density ensures that each nonempty open set contains one, so
these singletons form a $\pi$-base. $\blacksquare$
