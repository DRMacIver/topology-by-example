---
name: A hull with the Baire property
kind: general
status: lean
lean: TopologyByExample.exists_baireMeasurableSet_hull
---
## Statement

For every subset $S$ of a topological space $X$ there is a superset $H$
with the Baire property such that $H\setminus T$ is meagre for every
superset $T$ of $S$ with the Baire property.

A set has the *Baire property* if its symmetric difference with some open
set is [meagre](local-criterion-for-meagreness.md).

## Proof

Let $V$ be the union of all open $U$ such that $S\cap U$ is meagre.
Then $S\cap V$ is meagre by the
[local criterion](local-criterion-for-meagreness.md). In fact every
nonempty open set either misses $V$ or meets one such $U$ in a nonempty
open set.

Take $H=(X\setminus V)\cup S$. The closed set $X\setminus V$ differs from
its interior by a nowhere dense set, and the part of $H$ added to it
is meagre. Hence $H$ has the Baire property.

Given $T$ as in the statement, choose an open $W$ with $T\mathbin{\triangle}W$
meagre. The open set $X\setminus\overline W$ meets $S$ in a subset of
$T\setminus W$, so it lies in $V$. Therefore $H\setminus T$ is contained
in $\overline W\setminus T$. This is meagre, since $W\setminus T$ is
meagre and $\overline W\setminus W$ is nowhere dense. $\blacksquare$
