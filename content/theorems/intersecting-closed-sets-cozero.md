---
name: Cozero sets when uncountable closed sets meet
kind: general
concerns: {properties: [normal, cozero-complemented, locally-countable]}
status: lean
lean: TopologyByExample.ChartOrdinal.ClosedIntersection.cozero_iff
---
## Statement

Let $X$ be an uncountable [normal](../properties/normal.md)
[$T_1$](../properties/t1.md) space in which any two uncountable
closed sets meet and every countable set is contained in a
countable clopen set. A subset of $X$ is a
[cozero set](../glossary/zero-and-cozero-sets.md) exactly when it is
open and either it or its complement is countable.

## Proof

A continuous real function is [constant off a countable
set](intersecting-closed-sets-real-functions.md), so its nonzero
set has the stated form. Conversely, every countable open set
is cozero. Indeed, complete regularity gives a cozero neighbourhood
of each point inside the set, and countable unions of cozero sets
are cozero. For an open set $U$ with
countable complement, take a countable clopen
set $K$ containing $X\setminus U$. Then $U=(X\setminus K)\cup
(U\cap K)$ is a union of two cozero sets. $\blacksquare$
