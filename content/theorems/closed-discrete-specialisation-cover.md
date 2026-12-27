---
name: 'Closed discrete sets above a closed subspace'
kind: general
concerns:
  properties: [countable-extent, closed-discrete-continuum]
status: lean
lean: TopologyByExample.SameExtentTests.of_cover
---
## Statement

Suppose $X$ is a closed subspace of $Y$ and, apart from at most one
exception, each point of $Y$ lies above a point of $X$ in the
[specialisation preorder](../glossary/specialisation-preorder.md).
Then $X$ and $Y$ agree on [countable extent](../properties/countable-extent.md)
and on [having a closed discrete subset of size at least the continuum](../properties/closed-discrete-continuum.md).

## Proof

A closed discrete subset of $X$ is closed discrete in $Y$.
Conversely let $D$ be closed discrete in $Y$. If $y\in D$ and
$x\in X$ lies below $y$, then $x\in\overline{\{y\}}\subseteq D$.
Every neighbourhood of $x$ contains $y$, so discreteness forces
$y=x$. Thus $D\cap X$ is closed discrete in $X$ and misses at most
one point of $D$. For infinite $D$ this does not change the cardinality. $\blacksquare$
