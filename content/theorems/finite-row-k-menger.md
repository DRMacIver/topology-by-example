---
name: 'The k-Menger principle forces hemicompactness for finite row complements'
kind: general
concerns:
  properties: [k-menger, hemicompact, k-lindelof]
status: lean
lean: TopologyByExample.FiniteRows.Rows.hemi_of_kMenger
---
## Statement

A [k-Menger](../properties/k-menger.md) space with the
[topology of finite row complements](finite-row-complements.md)
is [hemicompact](../properties/hemicompact.md).

## Proof

By [k-Lindelöfness](k-menger-implies-k-lindelof.md)
and its [row criterion](finite-row-k-lindelof.md), every row is
countable. Suppose infinitely many rows are infinite, and let
$S_0,S_1,\ldots$ be distinct infinite rows. If $D_n\subseteq S_n$ is
finite for each $n$, then $\bigcup_n D_n$ is compact by the
[compactness criterion](finite-row-complements.md). The
[compact bound for finite selections](k-menger-finite-selections-compact-bound.md)
puts some $S_n$ inside a compact set, contrary to the same criterion.

Let $A$ be the union of the finitely many infinite rows.
It is countable. The sets $(X\setminus A)\cup F$ with $F\subseteq A$
finite form a countable family of compact sets. Every compact $K$
is contained in the member corresponding to $F=K\cap A$. $\blacksquare$
