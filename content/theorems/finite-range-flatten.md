---
name: Controlling a countable family of principal values
kind: general
concerns:
  properties: [normal, contractible]
  spaces: [finite-range-evaluations]
status: lean
lean: TopologyByExample.BingFunctions.flatten_countable
---
## Statement

For a countable subset $S\subseteq A$ there is a continuous
self-map of the [finite-range function space](../spaces/finite-range-evaluations/index.md)
$X_A$ homotopic to the identity, fixing every principal evaluation
and continuous into the uniform metric at nonprincipal points and
at $e_a$ for $a\in S$.

## Proof

Order $S$ so that each label has only finitely many predecessors.
For each $a\in S$ take the open set requiring $x(S)>3/4$,
$x(\{a\})>3/4$ and $x(\{b\})<1/4$ for predecessors $b$ of $a$.
These sets are disjoint and contain just their respective evaluations
among all of $D_A$. They form a discrete family. At an evaluation
outside $S$ use $x(S)<1/4$ to miss them all. At an evaluation in
$S$ use its own open set. Elsewhere use a uniform ball of radius
less than $1/4$, since points of distinct sets have uniform
distance greater than $1/2$.

The specified evaluations form a closed set since $D_A$ is
[closed](finite-range-closed.md) and [discrete](finite-range-discrete.md).
By [shrinking](finite-range-shrinking.md) the space is
[normal](shrinking-implies-normal.md). Take a continuous cutoff
equal to one near the specified evaluations and zero off the
union of the open sets. On each set interpolate linearly toward
its evaluation by the cutoff times the homotopy parameter, fixing
all other points. Locally at most one formula is needed. At a
principal point continuity follows by testing each coordinate
since the value there stays fixed. At a nonprincipal point the
formula is continuous into the uniform metric. At the selected
evaluations the last map is locally constant. $\blacksquare$
