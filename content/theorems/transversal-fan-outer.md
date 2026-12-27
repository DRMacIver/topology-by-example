---
name: 'Countable outer bases at countable compact sets'
kind: general
concerns:
  properties: [first-countable]
status: lean
lean: TopologyByExample.CompactTraceTests.outer_basis
---
## Statement

In a [first countable](../properties/first-countable.md) space,
a countable compact set $L$ has a countable outer base. That
is, there is a countable family of open sets containing $L$
such that every open set containing $L$ includes one of them.

## Proof

Take countable open local bases at all points of $L$.
From their union take the finite unions covering $L$, allowing
the empty union. There are only countably many. For an open
$G\supseteq L$ each point of $L$ has a chosen basic neighbourhood
inside $G$. By compactness finitely many of these cover $L$. $\blacksquare$
