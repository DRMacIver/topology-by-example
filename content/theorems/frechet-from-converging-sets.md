---
name: Topologies defined by converging sets
kind: general
concerns: {properties: [frechet-urysohn]}
status: lean
lean: TopologyByExample.frechet_of_converging_sets
---
## Statement

Let $o$ be a point of $X$ and $\mathcal A$ a family of subsets of $X$.
Suppose a set $U$ is open precisely when either $o\notin U$ or $A\setminus U$
is finite for every $A\in\mathcal A$. Then $X$ is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Take $x\in\overline S$. If $x\in S$ a constant sequence suffices.
Otherwise $x=o$, since all other points are isolated. The complement
of $S$ contains $o$ and is not open. Hence some $A\in\mathcal A$ meets
$S$ infinitely. Choose a sequence of distinct points in $A\cap S$.
Every neighbourhood of $o$ misses only finitely many of them, so they
converge to $o$. $\blacksquare$
