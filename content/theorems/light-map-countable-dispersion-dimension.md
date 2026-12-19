---
name: Light maps into spaces with a countable dispersion set
kind: general
concerns:
  properties: [sigma-compact, regular, t1, totally-disconnected, has-countable-dispersion-set, dim-at-most-one]
status: lean
lean: TopologyByExample.MonotoneLight.dimension
---
## Statement

Let $q:Y\to X$ be continuous with
[totally disconnected](../properties/totally-disconnected.md) fibres.
Suppose $Y$ is [σ-compact](../properties/sigma-compact.md),
[regular](../properties/regular.md) and [$T_1$](../properties/t1.md),
and $X$ is $T_1$ with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $Y$ has [covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

Fix a countable dispersion set $D$ of $X$. Intersect the fibres over
$D$ with the members of a countable compact cover of $Y$. The resulting
countable family consists of compact totally disconnected sets, since
the fibres are closed. Every connected subset of the remainder maps to
a connected subset of $X\setminus D$, hence lies in one fibre if nonempty.
It therefore has at most one point. The
[dimension bound for compact pieces](compact-pieces-dimension-one.md)
applies. $\blacksquare$
