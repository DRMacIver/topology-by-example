---
name: Cardinality
status: lean
lean: TopologyByExample.MisraAllPairs.cardinality_limit
---
## Statement

The all-pairs Misra limit has cardinality $\aleph_1$.

## Proof

The initial stage has cardinality $\aleph_1$. If a stage has this size, its ordered pairs index $\aleph_1$ copies of $E_0$, so the next quotient has at most $\aleph_1$ points. The old-stage embedding gives the opposite inequality. The disjoint union of all finite stages still has cardinality $\aleph_1$, so the quotient limit has at most that size. Its embedded initial stage gives the lower bound. $\blacksquare$
