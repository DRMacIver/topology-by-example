---
name: Cardinality
status: lean
lean: TopologyByExample.MisraSparse.EnumeratedLimit.cardinality
---
## Statement

The sparse Misra limit has cardinality $\aleph_1$.

## Proof

The initial stage has cardinality $\aleph_1$. At each finite step there are at most $\aleph_1$ designated copies, strands and edge indices, so at most $\aleph_1$ copies of $E_0$ are added. The next quotient has at most $\aleph_1$ points, and its old-stage embedding gives the reverse inequality. The countable disjoint union of the finite stages still has cardinality $\aleph_1$; its quotient has at most that size, while the embedded initial stage gives the lower bound. $\blacksquare$
