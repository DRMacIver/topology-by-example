---
name: Extending a dimension bound across one point
kind: general
concerns: {properties: [metrizable, finite-dimensional]}
status: lean
lean: TopologyByExample.PolishSpaces.coveringDimLe_of_puncture
---
## Statement

Let $p$ be a point of a metric space $X$. If the
[covering dimension](../properties/finite-dimensional.md) of
$X\setminus\{p\}$ is at most $d$ for a nonnegative integer $d$,
then $\dim X\le d$.

## Proof

The singleton $\{p\}$ and the sets $F_k$ of points at distance
at least $1/(k+1)$ from $p$, for $k\ge0$, form a countable closed
cover. Each $F_k$ is closed in the puncture and therefore has
dimension at most $d$. Indeed, extend a finite relative open cover
of $F_k$ to open sets in the puncture, add the complement of $F_k$
to every member and restrict a shrinking back to $F_k$.
The singleton has dimension zero, so the
[countable closed sum theorem](covering-dimension-countable-closed-sum.md)
applies. $\blacksquare$
