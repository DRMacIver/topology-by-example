---
name: Open covers of tails in ordinal spaces
kind: general
status: lean
lean: TopologyByExample.OrdinalTopologySpace.tail
concerns:
  properties: [ordinal-space, lindelof]
---
## Statement

Let $X$ be a well-ordered set with the order topology, and suppose $X$
is not [Lindelöf](../properties/lindelof.md). For every open cover
$\mathcal U$ of $X$ there exists $c\in X$ such that, for each $y>c$,
some member of $\mathcal U$ contains $(c,y]$.

## Proof

Every countable subset is bounded, since a countable cofinal subset
would give a countable cover by
[compact initial segments](ordinal-space-implies-compact-open-basis.md),
making $X$ Lindelöf.

If there is no such $c$, start at the least point and choose
$x_0<x_1<\cdots$ recursively so that no $(x_n,x_{n+1}]$ lies in a
single cover member. Their supremum $s$ exists by boundedness, since
the set of upper bounds has a least element. A member covering $s$
contains $(a,s]$ for some $a<s$. Taking $x_n>a$ gives a contradiction.
$\blacksquare$
