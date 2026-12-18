---
name: A C-space of cardinality at most continuum has weight at most continuum
kind: implication
hypotheses: [c-space, cardinality-at-most-c]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.weightAtMostContinuum_of_cSpace
---
## Statement

A [C-space](../properties/c-space.md) of
[cardinality at most continuum](../properties/cardinality-at-most-c.md)
has [weight at most continuum](../properties/weight-at-most-c.md).

## Proof

Take the interiors of all principal upper sets in the specialization
order. Given an open set $U$ and $x\in U$, the C-space condition supplies
a point $y\in U$ such that $x\in\operatorname{int}(\uparrow y)$.
Since $U$ is upward closed, $\uparrow y\subseteq U$. Thus these
interiors form a basis indexed by the points of the space. $\blacksquare$
