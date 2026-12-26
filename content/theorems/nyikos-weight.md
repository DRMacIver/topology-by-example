---
name: Weight of a first countable space of bounded cardinality
kind: general
status: lean
lean: TopologyByExample.Nyikos.topWeight_le_of_mk_le
concerns:
  properties: [first-countable]
---
## Statement

Let $\kappa$ be an infinite cardinal. If $X$ is
[first countable](../properties/first-countable.md) and $|X|\le\kappa$,
then $w(X)\le\kappa$. The *weight* $w(X)$ is the least cardinality of a
base for $X$.

## Proof

At each point take a countable open neighbourhood base. Their union
is a base for $X$, since every open set contains one of these
neighbourhoods about each of its points. The union has cardinality at
most $|X|\cdot\aleph_0\le\kappa$. $\blacksquare$
