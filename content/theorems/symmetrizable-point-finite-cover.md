---
name: Point-finite covers testing openness and symmetrizability
kind: general
concerns:
  properties: [symmetrizable, weakly-first-countable]
status: lean
lean: TopologyByExample.Develop.Symmetrizable.of_pointFinite_cover
---
## Statement

Let $(A_i)$ be a cover of $X$ by
[symmetrizable](../properties/symmetrizable.md) subspaces.
Suppose that each point belongs to only finitely many members
and that $U$ is open in $X$ whenever every $U\cap A_i$ is open
in $A_i$. Then $X$ is symmetrizable.

## Proof

Choose symmetric distances $d_i$ testing openness on the $A_i$,
truncated at one. For distinct $x,y$ take the minimum of one and
the distances $d_i(x,y)$ on the pieces containing both. This is
positive by point-finiteness. Give each point distance zero from
itself. For an open set containing $x$, take the minimum of one
and admissible radii in the finitely many pieces containing $x$.
The ball of that radius is in the open set. In the other direction
a ball of this distance at $x$ contains a ball about $x$ in each
such piece. Openness follows from the testing assumption.
$\blacksquare$
