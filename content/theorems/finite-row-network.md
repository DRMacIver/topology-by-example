---
name: Finite row complements have a countable network exactly when rows are countable and at most continuum many are occupied
kind: general
concerns:
  properties: [countable-network, countable, t1]
status: lean
lean: TopologyByExample.FiniteRows.Rows.network_iff
---
## Statement

A space with the [topology of finite row complements](finite-row-complements.md)
has a [countable network](../properties/countable-network.md) exactly
when each row is countable and the number of
[occupied](finite-row-complements.md) rows is at most the continuum.

## Proof

Suppose there is a countable network. Each row is discrete, so distinct
points in it need distinct network members isolating them from the rest
of the row. Also, every singleton is closed. Membership in the network
therefore distinguishes any two points. The resulting binary codes
bound the cardinality of the entire space by the continuum.

Conversely, give the rows distinct real labels $p(x)$ and number the
points in each row injectively by $n(x)\in\mathbb N$. For each $m$
and each rational open interval $V$ use the set
$$
\{x:p(x)\in V,\ n(x)=m\}.
$$
If $x\in U$ and $U$ is open, choose $V$ containing $p(x)$ but avoiding
every other label occurring in $X\setminus U$. This is possible since
only finitely many labels occur there. With $m=n(x)$ the displayed
set contains $x$ and is contained in $U$, since it meets the row
of $x$ only at $x$. $\blacksquare$
