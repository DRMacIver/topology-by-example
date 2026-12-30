---
name: 'A $W$-space has weight at most $\max\{\aleph_0,|X|\}$'
kind: general
concerns:
  properties: [w-space, weight-at-most-c, cardinality-at-most-c]
status: lean
lean: TopologyByExample.WSpace.weight_le_card
---
## Statement

For a space $X$ let the weight $w(X)$ be the least infinite cardinal
$\kappa$ such that $X$ has a base with at most $\kappa$ members.
For every [$W$-space](../properties/w-space.md) $X$,
$$
w(X)\le\max\{\aleph_0,|X|\}.
$$

## Proof

Fix a winning neighbourhood strategy at each point $x$. The
neighbourhoods it can prescribe form a local base at $x$. Indeed,
if none were contained in a particular neighbourhood $V$ of $x$,
the other player could always reply outside $V$. The resulting
sequence would fail to converge to $x$.

The interiors of the prescribed neighbourhoods, taken over all
points, therefore form a base. Each prescription is determined by
a point and a finite sequence of replies. There are at most
$\max\{\aleph_0,|X|\}$ such choices. $\blacksquare$
