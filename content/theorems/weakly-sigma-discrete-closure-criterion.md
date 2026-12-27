---
name: "Testing the closures of the discrete layers"
kind: general
concerns: {properties: [weakly-sigma-discrete]}
status: lean
lean: TopologyByExample.WeaklySigmaDiscreteSpace.initial_closed_iff
---
## Statement

Given a sequence of sets $D_n$ in $X$, the condition that each
$\bigcup_{i<n} D_i$ be closed is equivalent to
$\overline{D_n}\subseteq\bigcup_{i\le n}D_i$ for every $n$.
This gives a criterion for a discrete cover to witness
[weak σ-discreteness](../properties/weakly-sigma-discrete.md).

## Proof

A closed initial union containing $D_n$ contains its closure.
Conversely the closure of a finite union is the union of the
closures. If each closure lies in the initial union ending at
its own index, all initial unions are closed. $\blacksquare$
