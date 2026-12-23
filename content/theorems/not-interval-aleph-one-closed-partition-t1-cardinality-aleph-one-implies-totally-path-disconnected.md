---
name: 'If $[0,1]$ does not split into $\aleph_1$ closed sets, T₁ spaces of cardinality $\aleph_1$ have only constant paths'
kind: implication
hypotheses: [t1, cardinality-aleph-one]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.SmallSpaces.totallyPathDisconnected_of_mk_eq
axioms: ['~interval-aleph-one-closed-partition']
---
## Statement

Assume that [the unit interval is not a union of $\aleph_1$ disjoint nonempty closed sets](../axioms/interval-aleph-one-closed-partition.md). Every [T₁](../properties/t1.md) space of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md) is [totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

Let $X$ be such a space and let $\gamma:[0,1]\to X$ be a path. The nonempty fibres of $\gamma$ are closed, because points of $X$ are closed. They are pairwise disjoint and cover $[0,1]$, and there are at most $\aleph_1$ of them. By the assumption their number is not $\aleph_1$, so it is countable. Hence $\gamma$ is a path in the countable T₁ space $\gamma([0,1])$, and [such a path is constant](countable-t1-implies-totally-path-disconnected.md). $\blacksquare$
