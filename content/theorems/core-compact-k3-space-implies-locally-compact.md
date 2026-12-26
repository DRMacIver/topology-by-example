---
name: Core-compact $k_3$-spaces are locally compact
kind: implication
hypotheses: [core-compact, k3-space]
conclusion: locally-compact
status: lean
lean: TopologyByExample.CompactTests.locallyCompactSpace_of_coreCompact_kThree
---
## Statement

Every [core-compact](../properties/core-compact.md)
[$k_3$-space](../properties/k3-space.md) is
[locally compact](../properties/locally-compact.md).

## Proof

Let $x$ belong to an open set $U$. Choose an open neighbourhood $V$
of $x$ [way below](../glossary/way-below-relation.md) $U$.

We can interpolate between $V$ and $U$. For each $y\in U$ choose
open sets $A_y,B_y$ with $y\in A_y\ll B_y\ll U$. Finitely many of
the $A_y$ cover $V$. Let $W$ be the union of the corresponding $B_y$.
Then $V\ll W\ll U$, since finite unions preserve the way-below
relation by combining the finite subcovers.

Starting with $E_0=U$, repeat this interpolation to obtain open sets
with $V\ll E_{n+1}\ll E_n$ for every $n$. Their
[intersection is compact](k3-space-way-below-intersection.md).
It contains $V$ and lies in $U$, so it is the required compact
neighbourhood of $x$. $\blacksquare$
