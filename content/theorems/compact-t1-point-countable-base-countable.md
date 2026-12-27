---
name: "Counting the members of a point-countable base"
kind: general
concerns: {properties: [point-countable-base, compact, t1]}
status: lean
lean: TopologyByExample.countable_basis_of_compact
---
## Statement

Every [point-countable base](../properties/point-countable-base.md)
of a [compact](../properties/compact.md) [$T_1$ space](../properties/t1.md)
is countable.

## Proof

Let $U$ be a nonempty basic open set and fix $x\in U$.
Cover $X\setminus U$ by basic open sets missing $x$, using the
openness of $X\setminus\{x\}$. Compactness gives a finite subcover.
Adding $U$ now gives a finite basic cover of $X$ in which $U$ alone
covers $x$. There are only
[countably many such indispensable members](point-countable-indispensable-members.md),
on taking the union over all finite cover sizes. $\blacksquare$
