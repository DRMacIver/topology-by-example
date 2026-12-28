---
name: Countable closed unions of submetacompact spaces
kind: general
concerns: {properties: [submetacompact]}
status: lean
lean: TopologyByExample.SubmetacompactSpace.of_closed_cover
---
## Statement

A countable union of closed [submetacompact](../properties/submetacompact.md)
subspaces is submetacompact.

## Proof

Let $X=\bigcup_i F_i$ be the closed cover and let $\mathcal U$ be an
open cover of $X$. For each $i$ take a sequence of open covers of
$F_i$ refining the restriction of $\mathcal U$, with each point
belonging to only finitely many members of some cover in the sequence.

Lift each such cover to $X$ as follows. For each of its members $V$,
choose an open $W\subseteq X$ with $W\cap F_i=V$ and a member
$U\in\mathcal U$ containing $V$. Take $W\cap U$ as the lift of $V$.
Complete the cover by adjoining $U'\setminus F_i$ for all $U'\in\mathcal U$.
These sets are open since $F_i$ is closed. The resulting cover refines
$\mathcal U$ and at each point of $F_i$ its multiplicity is unchanged.

Enumerate the lifted covers over all $i$ as a single sequence.
Every point lies in some $F_i$, so at least one of these covers has
finite multiplicity there. $\blacksquare$
