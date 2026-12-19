---
name: A sequence criterion for a common point of nested open sets at $\aleph_1$
kind: general
concerns:
  properties: [cardinality-aleph-one, coherent, d-space, core-compact]
status: lean
lean: TopologyByExample.SequenceLimits.common_point_of_sequence
---
## Statement

Let $X$ be a [coherent](../properties/coherent.md)
[$d$-space](../properties/d-space.md) of
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md).
Suppose $V_0,V_1,\ldots$ are open with $V_{n+1}\ll V_n$, so every open
cover of $V_n$ has a finite subfamily covering $V_{n+1}$. If a sequence
is eventually in each $V_n$ and none of its terms is a cluster point
of the sequence, then $\bigcap_n V_n\ne\varnothing$.

## Proof

Apply the [thinning argument](aleph-one-coherent-core-compact-choquet.md)
to the given sequence, deciding the points of $X$ in turn. Every
subsequence used there has a cluster point in each $V_n$, since its
tail lies in $V_{n+1}\ll V_n$. The nested cluster sets have an
intersection meeting each $V_n$ by the same finite subcover argument.
Coherence makes this intersection directed, as the hypothesis on the
terms excludes cluster points above any term in the specialisation order.
The supremum of this directed set belongs to every $V_n$. $\blacksquare$
