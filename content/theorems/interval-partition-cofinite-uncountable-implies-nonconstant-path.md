---
name: 'Under a partition of the unit interval into $\aleph_1$ closed sets, uncountable cofinite spaces have nonconstant paths'
kind: implication
hypotheses: [has-cofinite-topology, ~countable]
conclusion: ~totally-path-disconnected
status: lean
lean: TopologyByExample.HasCofiniteTopology.not_totallyPathDisconnected
axioms: [interval-aleph-one-closed-partition]
---
## Statement

Assume that [the unit interval is a union of $\aleph_1$ disjoint nonempty closed sets](../axioms/interval-aleph-one-closed-partition.md). Then every
[uncountable](../properties/countable.md) space with the [cofinite topology](../properties/has-cofinite-topology.md) admits a [nonconstant path](../properties/totally-path-disconnected.md).

## Proof

Let $\mathcal S$ be a partition of $[0, 1]$ into $\aleph_1$ nonempty closed sets and let $X$ be an uncountable cofinite
space. Since $|X| \ge \aleph_1$, there is an injection $j : \mathcal S \to X$. Let $f : [0, 1] \to X$ send $t$ to $j(S)$,
where $S$ is the member of $\mathcal S$ containing $t$. Each fibre of $f$ is empty or a member of $\mathcal S$, so it is
closed. A proper closed subset of $X$ is finite, so its inverse image is a finite union of closed sets. Hence $f$ is
continuous. It takes $\aleph_1$ values, so it is not constant. $\blacksquare$
