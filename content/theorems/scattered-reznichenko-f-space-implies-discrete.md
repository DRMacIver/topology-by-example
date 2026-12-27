---
name: 'A scattered F-space with the Reznichenko property is discrete'
kind: implication
hypotheses: [scattered, reznichenko, f-space]
conclusion: discrete
status: lean
lean: TopologyByExample.ReznichenkoSpace.discrete_of_scattered_fSpace
---
## Statement

Every [scattered](../properties/scattered.md)
[$F$-space](../properties/f-space.md) with the
[Reznichenko property](../properties/reznichenko.md) is discrete.

## Proof

In fact every set of isolated points is closed. Otherwise take
a point $p$ in its closure but outside it. The Reznichenko
property gives a sequence of disjoint finite subsets such that
every neighbourhood of $p$ meets all but finitely many of them.

The unions over even and over odd indices are disjoint cozero sets.
Indeed, the space is [$T_1$](reznichenko-implies-t1.md), so each
union is a countable union of clopen singletons. Their closures
both contain $p$, contradicting the $F$-space property.

Now the isolated points are dense by scatteredness. Being closed
as well, they exhaust the space. $\blacksquare$
