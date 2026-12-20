---
name: The Reznichenko property implies $T_1$
kind: implication
hypotheses: [reznichenko]
conclusion: t1
status: lean
lean: TopologyByExample.ReznichenkoSpace.t1
---
## Statement

Any space with the [Reznichenko property](../properties/reznichenko.md)
is [$T_1$](../properties/t1.md).

## Proof

If a singleton had another point in its closure, apply the property
to that singleton. At most one of the disjoint finite subsets can
be nonempty, so even the whole space misses infinitely many of them. $\blacksquare$
