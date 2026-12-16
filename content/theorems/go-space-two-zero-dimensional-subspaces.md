---
name: 'Two zero-dimensional pieces of an ordered space'
kind: general
concerns: {properties: [go-space, zero-dimensional]}
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.two_zero_dimensional
---
## Statement

Every [GO-space](../properties/go-space.md) is a disjoint union of
two [zero-dimensional](../properties/zero-dimensional.md) subspaces.

## Proof

Choose a compatible linear order and use the
[two-colouring](two-colours-linear-order.md) in which each nonempty
monochromatic interval $[x,y)$ has a greatest element. The strict rays
of the order are open, since each point has convex neighbourhoods
excluding any prescribed other point.

Let $S$ be one colour class. Any $x<y$ in $S$ can be separated by a
clopen initial segment of $S$. If some $t$ in $(x,y)$ is missing from $S$,
cut at $t$. Otherwise $[x,y)$ is monochromatic, so its greatest element
$b$ is an immediate predecessor of $y$. In this case the rays below $y$
and above $b$ give the cut.

Given a convex neighbourhood $V$ of $x$ in $S$, if there is some $z<x$
in $V$, take the upper part of a cut between $z$ and $x$. This clopen
neighbourhood of $x$ has all its points below $x$ in $V$. If there is
no such $z$, the closed ray from $x$ upwards is itself open, since it
contains $V$ and the open ray above $x$. Repeat with the order reversed
and intersect the two clopen neighbourhoods to obtain one inside $V$. $\blacksquare$
